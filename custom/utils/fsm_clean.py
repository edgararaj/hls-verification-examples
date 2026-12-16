#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# /// script
# requires-python = ">=3.9"
# dependencies = ["lark>=1.1", "pydot>=2.0", "networkx>=3.0", "z3-solver>=4.12"]
# ///
"""
bambu_rewrite.py - Bambu FSM .dot cleaner expressed as a rewrite system.

Framework stack (the script itself only contains the *transformations*):
  pydot     DOT lexing/parsing                     (was: hand-written DOT parser)
  lark      C-expression grammar -> AST            (was: hand-written tokenizer/parser)
  networkx  dominators, natural loops, traces      (was: hand-written DFS code)
  z3        proofs for word-level recovery         (was: BDD / exhaustive evaluation)
  RULES     declarative pattern -> replacement table, applied to a fixpoint

Every rewrite carries a category and is recorded as provenance:
  EXACT, SEMANTICALLY_EQUIVALENT, MEMORY_RECONSTRUCTION, INFERRED, HIGH_LEVEL

Levels (--level, default 2):
  0 exact/equivalent syntactic rules      1 + memory (LOAD/STORE/ADDRESS)
  2 + C-like display & temp collapsing    3 + inferred/high-level (== --aggressive)

Usage:
  python bambu_rewrite.py input.dot -o clean.dot
  python bambu_rewrite.py input.dot --format text --view trace
  python bambu_rewrite.py input.dot --aggressive --deps --provenance --json ir.json
  python bambu_rewrite.py --list-rules          # show the rewrite table
  python bambu_rewrite.py --demo
"""
from __future__ import annotations

import argparse
import functools
import html as _html
import json
import re
import sys
from collections import Counter, OrderedDict, defaultdict

import networkx as nx
import pydot
from lark import Lark, Token, Transformer

try:
    import z3
except ImportError:  # word-level recovery is optional
    z3 = None

# =============================================================================
# 1. AST
# =============================================================================


class E:
    """kinds: num var str un bin cast deref addrof tern call index member assign if
    phiarg | semantic: bit lut concat slice addr load"""
    __slots__ = ('k', 'a', 'v', 't')

    def __init__(self, k, a=None, v=None, t=None):
        self.k, self.a, self.v, self.t = k, list(a) if a else [], v, t

    def clone(self):
        return E(self.k, [x.clone() for x in self.a], self.v, self.t)

    def key(self):
        return (self.k, self.v, self.t if self.k == 'cast' else None, tuple(x.key() for x in self.a))

    def __repr__(self):
        return "E(%s,%r,%r,%r)" % (self.k, self.v, self.t, self.a)


def num(v, t=''):
    return E('num', v=v, t=t)


def var(n):
    return E('var', v=n)


def walk(e):
    yield e
    for x in e.a:
        yield from walk(x)


def vars_of(e):
    return [n.v for n in walk(e) if n.k == 'var' and not n.v.startswith('$')]


def is_num(e, v=None):
    return e.k == 'num' and isinstance(e.v, int) and (v is None or e.v == v)


def esize(e):
    return sum(1 for _ in walk(e))


SEM_KINDS = {'bit', 'lut', 'concat', 'slice', 'addr', 'load'}
BINPREC = {'||': 2, '&&': 3, '|': 4, '^': 5, '&': 6, '==': 7, '!=': 7, '<': 8, '>': 8,
           '<=': 8, '>=': 8, '<<': 9, '>>': 9, '+': 10, '-': 10, '*': 11, '/': 11, '%': 11}
COMM = {'+', '*', '&', '|', '^', '==', '!=', '&&', '||'}
REL = {'==', '!=', '<', '>', '<=', '>=', '&&', '||'}
NEG = {'==': '!=', '!=': '==', '<': '>=', '>': '<=', '<=': '>', '>=': '<'}
STDW = {8: ('unsigned char', 'signed char'), 16: ('unsigned short', 'short'),
        32: ('unsigned int', 'int'), 64: ('unsigned long long', 'long long')}

# =============================================================================
# 2. C-expression grammar (lark)
# =============================================================================

GRAMMAR = r'''
start: stmts
pexpr: expr
stmts: stmt? (";" stmt?)*
?stmt: if_stmt | ret_stmt | expr
if_stmt: IF "(" expr ")" stmt?
ret_stmt: RETURN expr?
?expr: assign
?assign: cond
       | cond ASSIGNOP assign   -> assign
?cond: lor
     | lor "?" assign ":" cond  -> tern
?lor: land | lor OROR land      -> binop
?land: bor | land ANDAND bor    -> binop
?bor: bxor | bor BOR bxor       -> binop
?bxor: band | bxor BXOR band    -> binop
?band: eq | band BAND eq        -> binop
?eq: rel | eq EQOP rel          -> binop
?rel: sh | rel RELOP sh         -> binop
?sh: add | sh SHOP add          -> binop
?add: mul | add ADDOP mul       -> binop
?mul: unary | mul MULOP unary   -> binop
?unary: postfix
      | "-" unary  -> uminus
      | "+" unary  -> uplus
      | "!" unary  -> unot
      | "~" unary  -> ubnot
      | "*" unary  -> deref
      | "&" unary  -> addrof
      | CAST unary -> cast
?postfix: primary
        | postfix "[" expr "]"      -> index
        | postfix "(" args? ")"     -> call
        | postfix MEMBER NAME       -> member
?primary: NUMBER -> number
        | NAME   -> name
        | STRING -> string
        | "(" expr ")"
args: expr ("," expr)*

IF.3: /if\b/
RETURN.3: /return\b/
CAST.2: /\(\s*(?:(?:unsigned|signed|const|volatile|struct\s+\w+|union\s+\w+|enum\s+\w+|char|short|int|long|float|double|void|_Bool|bool|size_t|ssize_t|ptrdiff_t|u?int\d+_t|<unnamed-(?:un)?signed:\d+>|<\d+bit>)\s*\**\s*)+\)/
ASSIGNOP.1: /(?:<<|>>|[-+*\/%&|^])?=(?!=)/
OROR: "||"
ANDAND: "&&"
BOR: /\|(?![|=])/
BXOR: /\^(?!=)/
BAND: /&(?![&=])/
EQOP.3: /==|!=/
RELOP.2: /<=|>=|<(?![<=])|>(?![>=])/
SHOP.3: /<<(?!=)|>>(?!=)/
ADDOP: /[-+](?!=)/
MULOP: /[*\/%](?!=)/
MEMBER.3: /->|\./
NUMBER: /0[xX][0-9a-fA-F]+[uUlL]*|(?:\d+\.\d*|\.\d+)(?:[eE][+-]?\d+)?[fFlL]?|\d+(?:[eE][+-]?\d+)?[uUlL]*/
NAME: /[A-Za-z_$][A-Za-z_0-9$]*/
STRING: /"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'/
%import common.WS
%ignore WS
'''


def parse_number(txt):
    m = re.fullmatch(r'0[xX]([0-9a-fA-F]+)([uUlL]*)', txt)
    if m:
        return num(int(m.group(1), 16), m.group(2))
    m = re.fullmatch(r'(\d+)([uUlL]*)', txt)
    if m:
        return num(int(m.group(1)), m.group(2))
    return num(float(txt.rstrip('fFlL')), '')


def norm_type(text):
    words = re.findall(r'<unnamed-(?:un)?signed:\d+>|[A-Za-z_]\w*|\*', text)
    words = [w for w in words if w not in ('const', 'volatile')]
    out = ' '.join(w for w in words if w != '*')
    return (out + ''.join(w for w in words if w == '*')).strip()


class CTransformer(Transformer):
    def __init__(self, sem=False):
        super().__init__()
        self.sem = sem            # True when parsing rule patterns: bit(), LUT(), load() ... are semantic nodes

    def start(self, it): return it[0]
    def pexpr(self, it): return it[0]
    def stmts(self, it): return [x for x in it if isinstance(x, E)]
    def if_stmt(self, it): return E('if', [x for x in it if isinstance(x, E)])

    def ret_stmt(self, it):
        a = [x for x in it if isinstance(x, E)]
        return E('call', a, v='return') if a else var('return')

    def assign(self, it):
        l, op, r = it
        if str(op) != '=':
            r = E('bin', [l.clone(), r], v=str(op)[:-1])
        return E('assign', [l, r], v='=')

    def tern(self, it): return E('tern', it)
    def binop(self, it): return E('bin', [it[0], it[2]], v=str(it[1]))
    def uminus(self, it): return E('un', [it[0]], v='-')
    def uplus(self, it): return E('un', [it[0]], v='+')
    def unot(self, it): return E('un', [it[0]], v='!')
    def ubnot(self, it): return E('un', [it[0]], v='~')
    def deref(self, it): return E('deref', [it[0]])
    def addrof(self, it): return E('addrof', [it[0]])
    def cast(self, it): return E('cast', [it[1]], t=norm_type(str(it[0])))
    def index(self, it): return E('index', it)
    def args(self, it): return list(it)
    def member(self, it): return E('member', [it[0]], v=str(it[2]), t=str(it[1]))
    def number(self, it): return parse_number(str(it[0]))
    def name(self, it): return var(str(it[0]))
    def string(self, it): return E('str', v=str(it[0]))

    def call(self, it):
        fn = it[0]
        args = it[1] if len(it) > 1 else []
        if fn.k != 'var':
            raise ValueError("indirect call")
        nm = fn.v
        if self.sem and nm.lower() in SEM_KINDS:
            k = nm.lower()
            return E(k, args, v=tuple(a.v for a in args[1:]) if k == 'slice' else None)
        return E('call', args, v=nm)


@functools.lru_cache(maxsize=None)
def _parser():
    return Lark(GRAMMAR, parser='lalr', start=['start', 'pexpr'], maybe_placeholders=False)


def parse_stmts(text):
    return CTransformer().transform(_parser().parse(text, start='start'))


def parse_expr(text, sem=False):
    return CTransformer(sem).transform(_parser().parse(text, start='pexpr'))


def try_expr(text):
    try:
        return parse_expr(text)
    except Exception:
        return var(text.strip())


# =============================================================================
# 3. Printer
# =============================================================================


class Fmt:
    def __init__(self, names=None, clike=True):
        self.names = names or {}
        self.clike = clike

    def __call__(self, e, p=0):
        k = e.k
        if k == 'num':
            if e.t == 'hex' and isinstance(e.v, int) and e.v >= 0:
                return hex(e.v)
            return repr(e.v) if isinstance(e.v, float) else str(e.v)
        if k == 'var':
            return self.names.get(e.v, e.v)
        if k == 'str':
            return e.v
        if k == 'un':
            s = self(e.a[0], 12)
            return e.v + (' ' if s.startswith(e.v) else '') + s
        if k == 'bin':
            q = BINPREC[e.v]
            r = "%s %s %s" % (self(e.a[0], q), e.v, self(e.a[1], q + 1))
            return '(' + r + ')' if q < p else r
        if k == 'cast':
            r = "(%s)%s" % (e.t, self(e.a[0], 12))
            return '(' + r + ')' if p > 12 else r
        if k == 'deref':
            return '*' + self(e.a[0], 12)
        if k == 'addrof':
            return '&' + self(e.a[0], 12)
        if k == 'tern':
            r = "%s ? %s : %s" % (self(e.a[0], 2), self(e.a[1], 0), self(e.a[2], 1))
            return '(' + r + ')' if p > 1 else r
        if k == 'call':
            if e.v == 'return':
                return ('return ' + self(e.a[0])) if e.a else 'return'
            return "%s(%s)" % (e.v, ', '.join(self(x) for x in e.a))
        if k == 'phiarg':
            return "%s@%s" % (self(e.a[0], 13), e.v)
        if k == 'index':
            return "%s[%s]" % (self(e.a[0], 13), self(e.a[1]))
        if k == 'member':
            return "%s%s%s" % (self(e.a[0], 13), e.t, e.v)
        if k == 'assign':
            return "%s = %s" % (self(e.a[0]), self(e.a[1]))
        if k == 'if':
            return "if (%s)%s" % (self(e.a[0]), (' ' + self(e.a[1])) if len(e.a) > 1 else '')
        if k == 'bit':
            return "bit(%s, %s)" % (self(e.a[0]), self(e.a[1]))
        if k == 'slice':
            return "%s[%d:%d]" % (self(e.a[0], 13), e.v[0], e.v[1])
        if k == 'lut':
            return "LUT(%s, %s)" % (self(e.a[0]), self(e.a[1]))
        if k == 'concat':
            return "{%s}" % ', '.join(self(x) for x in e.a)
        if k == 'addr':
            return "ADDRESS(%s, %s)" % (self(e.a[0]), self(e.a[1]))
        if k == 'load':
            return ("%s[%s]" % (self(e.a[0], 13), self(e.a[1]))) if self.clike else \
                "LOAD(%s, %s)" % (self(e.a[0]), self(e.a[1]))
        return '<%s>' % k

# ----- type helpers -----------------------------------------------------------


def int_info(t):
    """(width, signed) for an integer type string, else None."""
    if not t or '*' in t:
        return None
    t = t.strip()
    m = re.fullmatch(r'<(\d+)bit>', t)
    if m:
        return int(m.group(1)), False  # Treated as unsigned bit-width
    m = re.fullmatch(r'(u?)int(\d+)_t', t)
    if m:
        return int(m.group(2)), m.group(1) == ''
    if t in ('_Bool', 'bool'):
        return 1, False
    words = t.split()
    unsigned = 'unsigned' in words
    words = [w for w in words if w not in ('unsigned', 'signed')]
    base = ' '.join(words) or 'int'
    if base != 'int':
        base = base.replace(' int', '')
    w = {'char': 8, 'short': 16, 'int': 32, 'long long': 64}.get(base)
    return (w, not unsigned) if w else None


def is_ptr_cast(e):
    return e.k == 'cast' and e.t.endswith('*')


def strip_casts(e):
    while e.k == 'cast':
        e = e.a[0]
    return e


def strip_int_casts(e):
    while e.k == 'cast' and int_info(e.t):
        e = e.a[0]
    return e


def struct_bool(e):
    return e.k in ('bit', 'lut') or (e.k == 'bin' and e.v in REL) or (e.k == 'un' and e.v == '!')


def cast_width(e):
    i = int_info(e.t) if e.k == 'cast' else None
    return i[0] if i else None


def is_signed(e):
    i = int_info(e.t) if e.k == 'cast' else None
    return bool(i and i[1])


ARITH = {'+', '-', '*', '/', '%', '&', '|', '^'}


def width_of(e, cx=None):
    """C *type* width of an expression (what wrap-around happens at), or None if unknown.
    Arithmetic is promoted to at least 32 bits, as in C."""
    k = e.k
    if k == 'cast':
        return cast_width(e)
    if k == 'num':
        if not isinstance(e.v, int):
            return None
        return 64 if ('L' in (e.t or '').upper() or e.v >= (1 << 32)) else 32
    if k in ('bit', 'lut'):
        return 1
    if k == 'load':
        i = int_info(e.t)
        return i[0] if i else None
    if k == 'var':
        return cx.var_width(e.v) if cx is not None and hasattr(cx, 'var_width') else None
    if k == 'un':
        if e.v == '!':
            return 32
        w = width_of(e.a[0], cx)
        return max(32, w) if w else None
    if k == 'bin':
        if e.v in REL:
            return 32
        if e.v in ('<<', '>>'):
            w = width_of(e.a[0], cx)
            return max(32, w) if w else None
        l, r = width_of(e.a[0], cx), width_of(e.a[1], cx)
        return max(32, l, r) if l and r else None
    if k == 'tern':
        l, r = width_of(e.a[1], cx), width_of(e.a[2], cx)
        return max(l, r) if l and r else None
    return None


def value_bits(e, cx=None):
    """How many low bits the *value* of e can occupy (for no-op mask detection)."""
    if e.k == 'num' and isinstance(e.v, int) and e.v >= 0:
        return max(e.v.bit_length(), 1)
    if e.k == 'bin' and e.v == '&':
        c = [w for w in (value_bits(x, cx) for x in e.a) if w]
        return min(c) if c else None
    return width_of(e, cx)


def strip_wide_casts(e, w):
    """Strip int casts only while they are at least w bits wide (safe under a w-bit truncation)."""
    while e.k == 'cast':
        i = int_info(e.t)
        if not i or i[0] < w:
            break
        e = e.a[0]
    return e


# =============================================================================
# 4. REWRITE ENGINE + RULE TABLE
# =============================================================================


@functools.lru_cache(maxsize=None)
def P(src):
    """Compile a rule pattern/template written in C syntax; $X are metavariables."""
    return parse_expr(src, sem=True)


def match(p, e, b):
    if p.k == 'var' and p.v.startswith('$'):
        if p.v in b:
            return b[p.v].key() == e.key()
        b[p.v] = e
        return True
    if p.k != e.k or p.v != e.v or len(p.a) != len(e.a):
        return False
    if p.k == 'cast' and p.t != e.t:
        return False
    snapshot = dict(b)
    if all(match(x, y, b) for x, y in zip(p.a, e.a)):
        return True
    b.clear()
    b.update(snapshot)
    if p.k == 'bin' and p.v in COMM and len(p.a) == 2:
        if match(p.a[0], e.a[1], b) and match(p.a[1], e.a[0], b):
            return True
        b.clear()
        b.update(snapshot)
    return False


def inst(t, b):
    if t.k == 'var' and t.v.startswith('$'):
        return b[t.v].clone()
    return E(t.k, [inst(x, b) for x in t.a], t.v, t.t)


class Rule:
    """pattern -> replacement.  `rep` is a template string or callable(b, cx, e) that
    may return an E, a (E, category, detail) tuple, or None.  `where(b, cx)` is a
    side condition.  pat=None means the callable inspects the node itself."""

    def __init__(self, name, cat, pat, rep, where=None, min_level=0):
        self.name, self.cat, self.where = name, cat, where
        self.pat_src = pat
        self.pat = P(pat) if isinstance(pat, str) else None
        self.rep_src = rep if isinstance(rep, str) else getattr(rep, '__name__', 'callable')
        self.rep = P(rep) if isinstance(rep, str) else rep


class Engine:
    def __init__(self, rules, cx):
        self.rules, self.cx = rules, cx

    def run(self, e, log, depth=0):
        e.a = [self.run(x, log, depth) for x in e.a]
        if depth > 40:
            return e
        for r in self.rules:
            b = {}
            if r.pat is not None:
                if not match(r.pat, e, b):
                    continue
                if r.where and not r.where(b, self.cx):
                    continue
                ne = r.rep(b, self.cx, e) if callable(r.rep) else inst(r.rep, b)
            else:
                ne = r.rep(None, self.cx, e)
            if ne is None:
                continue
            cat, detail = r.cat, ''
            if isinstance(ne, tuple):
                ne, cat, detail = ne
            if cat == 'DYNAMIC' or not self.cx.allowed(cat):
                continue
            log.append((cat, r.name + detail))
            return self.run(ne, log, depth + 1)
        return e


# ---- callable rules ------------------------------------------------------------

def r_fold(b, cx, e):
    if e.k != 'bin' or not (is_num(e.a[0]) and is_num(e.a[1])):
        return None
    l, r = e.a
    if l.v < 0 or r.v < 0:
        return None
    a, c, op = l.v, r.v, e.v
    res = None
    if op == '+': res = a + c
    elif op == '-' and a >= c: res = a - c
    elif op == '*': res = a * c
    elif op == '<<' and c < 64: res = a << c
    elif op == '>>' and c < 64: res = a >> c
    elif op == '&': res = a & c
    elif op == '|': res = a | c
    elif op == '^': res = a ^ c
    elif op == '/' and c: res = a // c
    elif op == '%' and c: res = a % c
    elif op in NEG:
        res = int({'==': a == c, '!=': a != c, '<': a < c, '>': a > c, '<=': a <= c, '>=': a >= c}[op])
    if res is None:
        return None
    width = 64 if 'L' in (l.t + r.t).upper() else 32
    if op not in NEG and res >= (1 << width):
        return None
    return num(res, l.t or r.t)


def r_unary_lit(b, cx, e):
    if e.k == 'un' and is_num(e.a[0]):
        x = e.a[0]
        if e.v == '-':
            return num(-x.v, x.t)
        if e.v == '!':
            return num(int(x.v == 0))
    return None


def r_cast(b, cx, e):
    if e.k != 'cast':
        return None
    x, ti = e.a[0], int_info(e.t)
    if x.k == 'cast' and x.t == e.t:
        return x
    if ti and is_num(x):
        w, sg = ti
        lo, hi = (-(1 << (w - 1)), (1 << (w - 1)) - 1) if sg else (0, (1 << w) - 1)
        if lo <= x.v <= hi:
            return num(x.v)
    if ti and ti[0] >= 1 and struct_bool(x):
        return x
    if x.k == 'cast':
        xi = int_info(x.t)
        if ti and xi and ti[0] <= xi[0]:
            return E('cast', [x.a[0]], t=e.t)
        if e.t.endswith('*') and x.t.endswith('*'):
            return E('cast', [x.a[0]], t=e.t)
    return None


def r_shiftshift(b, cx, e):
    a, c = b['$A'], b['$B']
    return E('bin', [b['$X'], num(a.v + c.v)], v='>>')


def r_mask_test(b, cx, e):
    m = b['$M']
    if is_num(m) and m.v > 0 and m.v & (m.v - 1) == 0:
        return E('bit', [strip_int_casts(b['$X']), num(m.v.bit_length() - 1)])
    return None


def r_mod2(b, cx, e):
    x = b['$X']
    unsigned = (x.k == 'cast' and int_info(x.t) and not int_info(x.t)[1]) or cx.onebit(x)
    return (E('bit', [strip_int_casts(x), num(0)]),
            'SEMANTICALLY_EQUIVALENT' if unsigned else 'INFERRED',
            '' if unsigned else ' (assumes unsigned)')


def r_lut_index(b, cx, e):
    T, idx = b['$T'], b['$I']
    if idx.k == 'concat':
        return None

    def flat(x):
        if x.k == 'bin' and x.v == '|':
            return flat(x.a[0]) + flat(x.a[1])
        if x.k == 'cast' and x.a[0].k == 'bin' and x.a[0].v == '|':
            return flat(x.a[0])
        return [x]
    terms = []
    for t in flat(idx):
        t0 = strip_int_casts(t)
        terms.append((t0.a[1].v, strip_int_casts(t0.a[0])) if (t0.k == 'bin' and t0.v == '<<' and is_num(t0.a[1]))
                     else (0, t0))
    if len(terms) == 1:
        if terms[0][0] == 0 and cx.onebit(terms[0][1]):
            return E('lut', [T, E('concat', [terms[0][1]])]), 'SEMANTICALLY_EQUIVALENT', ' (1-bit index)'
        return None
    if sorted(p for p, _ in terms) != list(range(len(terms))):
        return None
    terms.sort(key=lambda x: -x[0])
    ok = all(cx.onebit(t) for _, t in terms)
    return (E('lut', [T, E('concat', [t for _, t in terms])]),
            'SEMANTICALLY_EQUIVALENT' if ok else 'INFERRED', '' if ok else ' (assumes 1-bit terms)')


# ---- width / truncation rules ----------------------------------------------------

def r_rtl_shift_truncate(b, cx, e):
    """X << N >> N  ->  (<W-N bit>)X   (unsigned truncation)"""
    a, c, x = b['$A'], b['$B'], b['$X']
    if not (is_num(a) and is_num(c) and a.v == c.v and a.v > 0):
        return None
    W = width_of(x, cx)
    if not W or is_signed(x):          # signed >> is arithmetic: different semantics
        return None
    w = W - a.v
    return E('cast', [x], t='<%dbit>' % w) if 0 < w < W else None


def r_rtl_mask_truncate(b, cx, e):
    """X & (2^w - 1)  ->  (<w bit>)X   (literal may be on either side)"""
    if not (e.k == 'bin' and e.v == '&'):
        return None
    for x, m in ((e.a[0], e.a[1]), (e.a[1], e.a[0])):
        if is_num(m) and m.v > 1 and (m.v & (m.v + 1)) == 0:
            w = m.v.bit_length()
            W = width_of(x, cx)
            if W and w < W:
                return E('cast', [strip_wide_casts(x, w)], t='<%dbit>' % w)
    return None


def r_mask_noop(b, cx, e):
    """X & M -> X when M already covers every bit X can have, e.g. (<31bit>)Y & 0x7FFFFFFF"""
    if not (e.k == 'bin' and e.v == '&'):
        return None
    for x, m in ((e.a[0], e.a[1]), (e.a[1], e.a[0])):
        if is_num(m) and m.v > 0:
            W = value_bits(x, cx)
            if W and (m.v & ((1 << W) - 1)) == (1 << W) - 1:
                return x
    return None


def r_shl_distribute_const(b, cx, e):
    """(X + C) << s -> (X << s) + (C << s mod 2^W); an outer wide cast is kept around the result."""
    if not (e.k == 'bin' and e.v == '<<' and is_num(e.a[1])):
        return None
    W = width_of(e, cx)                    # promoted type width of the shift (>= 32)
    if not W:
        return None
    left = strip_wide_casts(e.a[0], W)
    if not (left.k == 'bin' and left.v == '+'):
        return None
    for i in (0, 1):
        if is_num(left.a[i]):
            c = (left.a[i].v << e.a[1].v) & ((1 << W) - 1)
            out = E('bin', [E('bin', [left.a[1 - i], e.a[1]], v='<<'), num(c)], v='+')
            if e.a[0].k == 'cast':          # preserve the truncation the cast performed
                out = E('cast', [out], t=e.a[0].t)
            return out
    return None


NEG_CONST_LIMIT = 1 << 16     # only turn "+ big" into "- small" when the negative is small


def r_const_sign_normalize(b, cx, e):
    """x + 0xFFFFFFFE (32-bit) -> x - 2"""
    if not (e.k == 'bin' and e.v == '+'):
        return None
    W = width_of(e, cx)
    if not W:
        return None
    for i in (0, 1):
        c = e.a[i]
        if is_num(c) and (1 << (W - 1)) <= c.v < (1 << W) and (1 << W) - c.v <= NEG_CONST_LIMIT:
            return E('bin', [e.a[1 - i], num((1 << W) - c.v)], v='-')
    return None


def r_cast_const_norm(b, cx, e):
    """(T_w)(x + C) -> (T_w)(x - (2^w - C)) for large C"""
    if e.k != 'cast':
        return None
    i = int_info(e.t)
    inner = e.a[0]
    if not i or i[0] < 2 or not (inner.k == 'bin' and inner.v == '+'):
        return None
    W = i[0]
    for j in (0, 1):
        c = inner.a[j]
        if is_num(c):
            cv = c.v & ((1 << W) - 1)
            if cv >= (1 << (W - 1)) and (1 << W) - cv <= NEG_CONST_LIMIT:
                return E('cast', [E('bin', [inner.a[1 - j], num((1 << W) - cv)], v='-')], t=e.t)
    return None


def r_bit_extract(b, cx, e):
    """(x >> k) & 1 -> bit(x,k) | (T >> idx) & 1 -> LUT(T,idx) | x & 1 -> bit(x,0)"""
    if not (e.k == 'bin' and e.v == '&'):
        return None
    for x, m in ((e.a[0], e.a[1]), (e.a[1], e.a[0])):
        if not is_num(m, 1):
            continue
        core = strip_int_casts(x)
        if core.k == 'bin' and core.v == '>>':
            v0, k = strip_int_casts(core.a[0]), core.a[1]
            if v0.k == 'num':
                return None if is_num(k) else E('lut', [v0, k])
            return E('bit', [v0, k])
        if struct_bool(core):
            return core
        if core.k != 'num':
            return E('bit', [core, num(0)])
    return None


def r_nested_bit_cast(b, cx, e):
    """(<W2>bit)(<W1>bit)X with W1 <= W2  ->  (<W1>bit)X   (zero-extension is a no-op)"""
    if e.k == 'cast' and e.a[0].k == 'cast':
        inner_m = re.fullmatch(r'<(\d+)bit>', e.a[0].t)
        outer_m = re.fullmatch(r'<(\d+)bit>', e.t)
        if inner_m and outer_m and int(inner_m.group(1)) <= int(outer_m.group(1)):
            return e.a[0]
    return None


def r_deref_load(b, cx, e):
    via = []
    r = cx.addr_of(b['$P'], via)
    if not r:
        return None
    if cx.cur_op is not None:
        cx.cur_op.via.update(via)
    return E('load', [r[0], r[1]], t=cx.elem_type(b['$P']))


def make_rules():
    R = []

    def add(name, cat, pat, rep, where=None):
        R.append(Rule(name, cat, pat, rep, where))
    EX, SE, MR = 'EXACT', 'SEMANTICALLY_EQUIVALENT', 'MEMORY_RECONSTRUCTION'
    isn = lambda *ks: (lambda b, cx: all(is_num(b[k]) and b[k].v >= 0 for k in ks))
    even_c = lambda b, cx: is_num(b['$C']) and b['$C'].v % 2 == 0
    # constants & identities ----------------------------------------------------
    add('const-fold', EX, None, r_fold)
    add('unary-literal', EX, None, r_unary_lit)
    add('x+0', EX, '$X + 0', '$X')
    add('x-0', EX, '$X - 0', '$X')
    add('x*1', EX, '$X * 1', '$X')
    add('x/1', EX, '$X / 1', '$X')
    add('x|0', EX, '$X | 0', '$X')
    add('x^0', EX, '$X ^ 0', '$X')
    add('x<<0', EX, '$X << 0', '$X')
    add('x>>0', EX, '$X >> 0', '$X')
    add('x*0', EX, '$X * 0', '0', lambda b, cx: cx.pure(b['$X']))
    add('+x', EX, '+$X', '$X')
    add('cast-simplify', EX, None, r_cast)
    add('nested-bit-cast', SE, None, r_nested_bit_cast)
    add('shift-shift', SE, '($X >> $A) >> $B', r_shiftshift, isn('$A', '$B'))
    # width / truncation --------------------------------------------------------
    add('mask-noop', SE, None, r_mask_noop)
    add('shl-shr-trunc', SE, '$X << $A >> $B', r_rtl_shift_truncate)
    add('mask-trunc', SE, None, r_rtl_mask_truncate)
    # (n>>1<<1) + C | bit(n,0)  ==  n + C   when C is even (the OR is really an add)
    add('clear-lowbit-or+', SE, '((($X >> 1) << 1) + $C) | bit($X, 0)', '$X + $C', even_c)
    add('clear-lowbit-or-', SE, '((($X >> 1) << 1) - $C) | bit($X, 0)', '$X - $C', even_c)
    add('shl-dist-const', SE, None, r_shl_distribute_const)
    add('const-signnorm', SE, None, r_const_sign_normalize)
    add('cast-const-norm', SE, None, r_cast_const_norm)
    # bit-level -----------------------------------------------------------------
    add('bit-extract', SE, None, r_bit_extract)
    add('mask-test', SE, '($X & $M) != 0', r_mask_test)
    add('mod2->bit', 'DYNAMIC', '$X % 2', r_mod2)
    add('bit0-of-1bit', EX, 'bit($X, 0)', '$X', lambda b, cx: cx.onebit(b['$X']))
    # booleans ------------------------------------------------------------------
    for op, neg in NEG.items():
        add('negate-' + op, SE, '!($A %s $B)' % op, '$A %s $B' % neg)
    add('double-negation', EX, '!!$X', '$X', lambda b, cx: struct_bool(b['$X']))
    add('bool!=0', EX, '$X != 0', '$X', lambda b, cx: struct_bool(b['$X']))
    add('bool==1', EX, '$X == 1', '$X', lambda b, cx: struct_bool(b['$X']))
    add('bool==0', EX, '$X == 0', '!$X', lambda b, cx: struct_bool(b['$X']))
    add('lut-index', 'DYNAMIC', 'lut($T, $I)', r_lut_index, lambda b, cx: is_num(b['$T']))
    # memory --------------------------------------------------------------------
    add('deref->LOAD', MR, '*$P', r_deref_load)
    return R


RULES = make_rules()

# =============================================================================
# 5. DOT loading (pydot)
# =============================================================================

_HTML_BREAK = re.compile(r'<\s*(?:br|/tr|/table|/p|/div|hr|vr)\b[^>]*>', re.I)
_HTML_TAG_ANY = re.compile(r'</?[A-Za-z][^>]*>')
_HTML_TAG_KNOWN = re.compile(r'</?\s*(?:table|tr|td|th|font|b|i|u|s|o|sub|sup|br|hr|vr|img|p|div|span|pre|code)\b[^>]*>', re.I)
_ENTITY = re.compile(r'&(?:lt|gt|amp|quot|apos|nbsp|#\d+|#[xX][0-9a-fA-F]+);')


def sanitize_label(s, is_html=False):
    """HTML-like markup -> plain text (<BR/> -> newline, tags dropped, entities decoded)."""
    if not is_html and '<' not in s and '&' not in s:
        return s
    s = _HTML_BREAK.sub('\n', s)
    s = _HTML_TAG_ANY.sub('', s) if is_html else _HTML_TAG_KNOWN.sub('', s)
    if _ENTITY.search(s):
        s = _html.unescape(s)
    return s


def _val(v):
    v = str(v)
    if len(v) >= 2 and v[0] == '"' and v[-1] == '"':
        return sanitize_label(v[1:-1].replace('\\"', '"'))
    if len(v) >= 2 and v[0] == '<' and v[-1] == '>':
        return sanitize_label(v[1:-1], True)
    return v


def _name(n):
    n = str(n)
    if len(n) >= 2 and n[0] == '"' and n[-1] == '"':
        return n[1:-1]
    return n.split(':')[0]


class DEdge:
    def __init__(self, src, dst, attrs, order):
        self.src, self.dst, self.attrs, self.order = src, dst, attrs, order
        self.gexpr, self.gtext, self.graw, self.back, self.gprov = None, '', '', False, set()


class DotGraph:
    def __init__(self):
        self.name = ''
        self.nodes = OrderedDict()
        self.edges = []


def load_dot(text):
    graphs = pydot.graph_from_dot_data(text)
    if not graphs:
        raise ValueError("no graph found in DOT input")
    g = DotGraph()
    top = graphs[0]
    g.name = _val(top.get_name() or '')

    def visit(gr):
        for n in gr.get_nodes():
            nm = _name(n.get_name())
            if nm in ('node', 'edge', 'graph', ''):
                continue
            g.nodes.setdefault(nm, {}).update({k: _val(v) for k, v in n.get_attributes().items()})
        for e in gr.get_edges():
            s, d = _name(e.get_source()), _name(e.get_destination())
            for x in (s, d):
                g.nodes.setdefault(x, {})
            g.edges.append(DEdge(s, d, {k: _val(v) for k, v in e.get_attributes().items()}, len(g.edges)))
        for sg in gr.get_subgraphs():
            visit(sg)
    visit(top)
    return g


# =============================================================================
# 6. FSM IR
# =============================================================================

CAT_ORDER = ['EXACT', 'SEMANTICALLY_EQUIVALENT', 'MEMORY_RECONSTRUCTION', 'INFERRED', 'HIGH_LEVEL']


class _Unsup(Exception):
    pass


class Op:
    def __init__(self, state, idx, raw):
        self.state, self.idx, self.raw = state, idx, raw
        self.kind = 'raw'            # assign | store | expr | branch | raw
        self.lhs = self.rhs = self.mem = self.pred = None
        self.err = None
        self.rules = []              # (category, rule)
        self.orig_uses = set()
        self.via = set()
        self.hidden = None
        self.drhs = self.dmem = None
        self.prov_vars, self.prov_states = set(), set()
        self.deps = []

    @property
    def dst(self):
        return self.lhs.v if self.lhs is not None and self.lhs.k == 'var' else None


class State:
    def __init__(self, sid, order, attrs):
        self.id, self.order, self.attrs = sid, order, attrs
        self.name, self.bb, self.meta, self.ops, self.raw_lines = sid, None, [], [], []


def split_label(label):
    return [p.strip() for p in re.split(r'\\[nlr]|\n|\r', label) if p.strip()]


def unescape_record(s):
    # DOT/record escapes (backslash + pipe/brace/angle/amp...) -> plain char; \l \n \r kept
    s = s.replace('\\\\|', '|')
    return re.sub(r'\\([^nlr\\])', r'\1', s)


_REC = re.compile(r'^\s*(?P<name>[^|{}]*?)\s*(?<!\\)\|\s*\{(?P<body>.*)\}\s*(?<!\\)\|\s*(?P<bb>[^|{}]*?)\s*$', re.S)
_HDR = re.compile(r'^(S_?\d+|BB_?\d+)\b')


def build_fsm(g):
    states = OrderedDict()
    for i, (nid, attrs) in enumerate(g.nodes.items()):
        st = State(nid, i, attrs)
        label = attrs.get('label', '')
        m = _REC.match(label)
        if m:                                   # record style:  S_1 | { ops } | BB4
            st.name = m.group('name').strip() or nid
            bbtxt = m.group('bb').strip()
            bm = re.search(r'BB_?(\d+)', bbtxt)
            st.bb = bm.group(1) if bm else None
            st.raw_lines = split_label(unescape_record(m.group('body')))
        else:                                   # plain multi-line labels
            lines = split_label(label)
            k = 0
            while k < len(lines) and '=' not in lines[k] and ';' not in lines[k] \
                    and not ('(' in lines[k] and not _HDR.match(lines[k])):
                st.meta.append(lines[k])
                k += 1
            for ln in st.meta:
                m2 = re.match(r'^(S_?\d+)\b', ln)
                if m2 and st.name == nid:
                    st.name = m2.group(1)
                m2 = re.search(r'\bBB_?(\d+)\b', ln)
                if m2 and st.bb is None:
                    st.bb = m2.group(1)
            if st.name == nid and re.fullmatch(r'\d+', nid):
                st.name = 'S_' + nid
            st.raw_lines = [unescape_record(x) for x in lines[k:]]
        states[nid] = st
    return states


# =============================================================================
# 7. THE CLEANER (passes drive the rewrite engine)
# =============================================================================


class Cleaner:
    def __init__(self, g, level=2, aggressive=False, temp_re=r'^_\d+(?:_\w+)?$', max_inline=12,
                 inline_loads=True, hide_addr=True, aliases=None, bitvec=True, ztimeout=5000,
                 default_width=32, var_widths=None):
        self.g = g
        self.level = 3 if aggressive else level
        self.temp_re = re.compile(temp_re)
        self.max_inline, self.inline_loads, self.hide_addr = max_inline, inline_loads, hide_addr
        self.manual_alias = dict(aliases or {})
        self.bitvec, self.zt = bitvec, ztimeout
        self.default_width = default_width
        self.var_widths = dict(var_widths or {})
        self._wvisit = set()
        self.states = build_fsm(g)
        self.edges = g.edges
        self.engine = Engine(RULES, self)
        self.cur_op = None
        self.memobjs, self.deref_vars = set(), set()
        self.alias, self.net, self.orig_used = {}, {}, set()
        self.branch_used = set()
        self.parse_errors = 0
        self.stats = Counter()
        self.inl = {}
        self.guard_occ, self.guard_src = Counter(), defaultdict(set)
        self.plain = False
        self.defs, self.uses, self.occ = defaultdict(list), defaultdict(list), Counter()

    # ------------------------------------------------------------------ helpers
    def all_ops(self):
        for st in self.states.values():
            yield from st.ops

    def allowed(self, cat):
        if cat in ('EXACT', 'SEMANTICALLY_EQUIVALENT'):
            return True
        if cat == 'MEMORY_RECONSTRUCTION':
            return self.level >= 1
        return self.level >= 3

    def is_temp(self, name):
        return bool(self.temp_re.match(name))

    def res(self, name):
        ops = self.defs.get(name)
        return ops[0].rhs if ops and len(ops) == 1 and ops[0].kind == 'assign' else None

    def var_width(self, name):
        """Type width of a variable: manual table, else inferred from its single definition,
        else the default (32).  Returns None for pointers/addresses."""
        if name in self.var_widths:
            return self.var_widths[name]
        if name in self._wvisit:               # definition cycle
            return self.default_width
        self._wvisit.add(name)
        try:
            d = self.res(name)
            if d is not None:
                if d.k == 'addr' or is_ptr_cast(d):
                    return None
                w = width_of(d, self)
                if w:
                    return w
            return self.default_width
        finally:
            self._wvisit.discard(name)

    def pure(self, e):
        return all(n.k not in ('call', 'assign', 'deref') for n in walk(e))

    def has_load(self, e):
        return any(n.k == 'load' for n in walk(e))

    def fmt(self):
        return Fmt(self.alias, clike=self.level >= 2)

    def norm(self, e, op=None):
        self.cur_op = op
        out = self.engine.run(e.clone(), op.rules if op is not None else [])
        self.cur_op = None
        return out

    def index(self):
        self.defs, self.uses, self.occ = defaultdict(list), defaultdict(list), Counter()
        for op in self.all_ops():
            if op.dst:
                self.defs[op.dst].append(op)
            seen = set()
            for v in self.use_vars(op):
                self.occ[v] += 1
                if v not in seen:
                    seen.add(v)
                    self.uses[v].append(op)

    def use_vars(self, op):
        vs = []
        if op.rhs is not None:
            vs += vars_of(op.rhs)
        if op.lhs is not None and op.lhs.k != 'var':
            vs += vars_of(op.lhs)
        if op.mem:
            vs += vars_of(op.mem[0]) + vars_of(op.mem[1])
        if op.pred is not None:
            vs += vars_of(op.pred)
        return [v for v in vs if v not in self.memobjs]

    # ------------------------------------------------------------------ semantic predicates used by rules
    def onebit(self, e, depth=0):
        if struct_bool(e):
            return True
        if e.k == 'num':
            return is_num(e, 0) or is_num(e, 1)
        if e.k == 'cast':
            return self.onebit(e.a[0], depth)
        if e.k == 'bin' and e.v == '&' and (is_num(e.a[0], 1) or is_num(e.a[1], 1)):
            return True
        if e.k == 'tern':
            return self.onebit(e.a[1], depth) and self.onebit(e.a[2], depth)
        if e.k == 'var' and depth < 6:
            d = self.res(e.v)
            return d is not None and self.onebit(d, depth + 1)
        return False

    def pick_base(self, l, r):
        named = lambda x: x.k == 'var' and not self.is_temp(x.v)
        if is_ptr_cast(l) and not is_ptr_cast(r):
            b, i = l, r
        elif is_ptr_cast(r) and not is_ptr_cast(l):
            b, i = r, l
        else:
            ln, rn = strip_casts(l), strip_casts(r)
            b, i = (r, l) if (named(rn) and not named(ln)) else (l, r)
        ii = strip_casts(i)
        return strip_casts(b), (ii if ii.k in ('var', 'num') else i)

    def addr_of(self, e, via, depth=0):
        e = strip_casts(e)
        if e.k == 'addr':
            return e.a[0], e.a[1]
        if e.k == 'bin' and e.v == '+':
            return self.pick_base(e.a[0], e.a[1])
        if e.k == 'var':
            if depth < 8:
                d = self.res(e.v)
                if d is not None:
                    r = self.addr_of(d, via, depth + 1)
                    if r:
                        via.append(e.v)
                        return r
            return e, num(0)
        return None

    @staticmethod
    def elem_type(e):
        while e.k == 'cast':
            if e.t.endswith('*'):
                return e.t[:-1].strip()
            e = e.a[0]
        return None

    # ------------------------------------------------------------------ parsing of labels into ops
    def add_stmt(self, st, ln, e):
        pred = None
        if e.k == 'if':
            cond = e.a[0]
            if len(e.a) == 1:
                op = Op(st.id, len(st.ops), ln)
                op.kind, op.rhs = 'branch', cond
                op.orig_uses = set(vars_of(cond))
                st.ops.append(op)
                return
            if not (is_num(cond) and cond.v):
                pred = cond
            e = e.a[1]
        op = Op(st.id, len(st.ops), ln)
        if e.k == 'assign':
            op.kind, op.lhs, op.rhs = 'assign', e.a[0], e.a[1]
        else:
            op.kind, op.rhs = 'expr', e
        op.pred = pred
        op.orig_uses = set(vars_of(op.rhs)) | (set(vars_of(op.lhs)) if op.lhs is not None and op.lhs.k != 'var' else set()) \
            | (set(vars_of(pred)) if pred is not None else set())
        st.ops.append(op)

    def parse_ops(self):
        for st in self.states.values():
            for ln in st.raw_lines:
                phis = []

                def _sub(m):
                    pm = re.match(r'^\s*([A-Za-z_$][\w$]*)\s*=\s*gimple_phi\s*\((.*)\)\s*$', m.group(1), re.S)
                    if pm:
                        phis.append((pm.group(1), pm.group(2)))
                    return ' '
                text = re.sub(r'/\*(.*?)\*/', _sub, ln, flags=re.S)
                text = re.sub(r'//.*$', '', text).strip()
                for name, args in phis:
                    op = Op(st.id, len(st.ops), ln)
                    op.kind, op.lhs = 'assign', var(name)
                    op.rhs = E('call', [E('phiarg', [try_expr(v)], v=bb)
                                        for v, bb in re.findall(r'<\s*([^,<>]+?)\s*,\s*(BB_?\d+)\s*>', args)], v='phi')
                    op.orig_uses = set(vars_of(op.rhs))
                    st.ops.append(op)
                if not text:
                    continue
                try:
                    stmts = parse_stmts(text)
                except Exception as ex:
                    op = Op(st.id, len(st.ops), ln)
                    op.err = str(ex).splitlines()[0]
                    self.parse_errors += 1
                    st.ops.append(op)
                    continue
                for e in stmts:
                    self.add_stmt(st, ln, e)

    # ------------------------------------------------------------------ passes: normalize + memory
    def pass_normalize(self):
        for op in self.all_ops():
            for attr in ('lhs', 'rhs', 'pred'):
                e = getattr(op, attr)
                if e is not None and (attr != 'lhs' or e.k != 'var'):
                    setattr(op, attr, self.norm(e, op))
            if op.mem:
                op.mem = (self.norm(op.mem[0], op), self.norm(op.mem[1], op), op.mem[2])

    def pass_memory_ops(self):
        """Statement-level memory recovery: `*(p) = v` -> STORE, `p = a + i` -> ADDRESS."""
        for op in self.all_ops():
            if op.kind == 'assign' and op.lhs.k == 'deref':
                via = []
                r = self.addr_of(op.lhs.a[0], via)
                if r:
                    op.kind, op.mem = 'store', (r[0], r[1], self.elem_type(op.lhs.a[0]))
                    op.via.update(via)
                    op.lhs = None
                    op.rules.append(('MEMORY_RECONSTRUCTION', 'deref-assign->STORE'))
            if op.kind == 'assign' and op.dst and op.rhs is not None:
                t = strip_casts(op.rhs)
                if t.k == 'bin' and t.v == '+' and (op.dst in self.deref_vars or is_ptr_cast(t.a[0])
                                                    or is_ptr_cast(t.a[1]) or is_ptr_cast(op.rhs)):
                    b, i = self.pick_base(t.a[0], t.a[1])
                    op.rhs = E('addr', [b, i])
                    op.rules.append(('MEMORY_RECONSTRUCTION', 'ptr-arith->ADDRESS'))
        for op in self.all_ops():
            es = ([op.rhs] if op.rhs is not None else []) + (list(op.mem[:2]) if op.mem else [])
            for e in es:
                for n in walk(e):
                    if n.k in ('load', 'addr') and n.a[0].k == 'var':
                        self.memobjs.add(n.a[0].v)
            if op.mem and op.mem[0].k == 'var':
                self.memobjs.add(op.mem[0].v)

    # ------------------------------------------------------------------ bit-vector / LUT recovery (z3)
    def bit_source(self, e, depth=0):
        if e.k == 'cast' and int_info(e.t) and int_info(e.t)[0] == 1:
            return self.bit_source(e.a[0], depth)
        if (e.k == 'bit' and e.a[0].k == 'var' and is_num(e.a[1]) and len(self.defs.get(e.a[0].v, [])) <= 1
                and e.a[0].v not in self.net):
            return e.a[0].v, e.a[1].v
        if e.k == 'var' and depth < 4 and e.v in self.net:
            return self.bit_source(self.net[e.v], depth + 1)
        return None

    def regroup(self, terms):
        items = []
        for t in terms:
            bs = self.bit_source(t)
            if bs and items and items[-1][0] == 'b' and items[-1][1] == bs[0] and items[-1][3] == bs[1] + 1:
                items[-1][3] = bs[1]
            elif bs:
                items.append(['b', bs[0], bs[1], bs[1]])
            else:
                items.append(['t', t])
        return [it[1] if it[0] == 't' else
                (E('bit', [var(it[1]), num(it[2])]) if it[2] == it[3]
                 else E('slice', [var(it[1])], v=(it[2], it[3]))) for it in items]

    def view(self, X, lo, m, sgn=False, eq=False):
        """Word view: full-width (32/64) *input* words print plainly for signed compares
        and (in)equality; narrower words keep explicit casts."""
        if lo == 0 and m in (32, 64) and not self.defs.get(X) and (sgn or eq):
            return var(X)
        if lo == 0 and m in STDW:
            return E('cast', [var(X)], t=STDW[m][1 if sgn else 0])
        if m == 1:
            return E('bit', [var(X), num(lo)])
        return E('slice', [var(X)], v=(lo + m - 1, lo))

    def build_iv(self, X, lo, m, sgn, a, b):
        full = 1 << m
        dmin, dmax = (-(full >> 1), (full >> 1) - 1) if sgn else (0, full - 1)
        V = self.view(X, lo, m, sgn, eq=(a == b))
        if a == b:
            return E('bin', [V, num(a)], v='==')
        if a == dmin:
            return E('bin', [V, num(b)], v='<=')
        if b == dmax:
            return E('bin', [V, num(a)], v='>=')
        return E('bin', [E('bin', [V, num(a)], v='>='), E('bin', [V.clone(), num(b)], v='<=')], v='&&')

    def cube_expr(self, X, lo, mask, val):
        a, b = (mask & -mask).bit_length() - 1, mask.bit_length() - 1
        if mask == (1 << (b + 1)) - (1 << a):
            w, v = b - a + 1, val >> a
            if w == 1:
                bt = E('bit', [var(X), num(lo + a)])
                return bt if v else E('un', [bt], v='!')
            V = E('cast', [var(X)], t=STDW[w][0]) if (lo + a == 0 and w in STDW) \
                else E('slice', [var(X)], v=(lo + b, lo + a))
            return E('bin', [V, num(v)], v='==')
        return E('bin', [E('bin', [var(X), num(mask << lo, 'hex')], v='&'), num(val << lo, 'hex')], v='==')

    # ---- z3 plumbing
    def _unsat(self, *fs):
        s = z3.Solver()
        s.set('timeout', self.zt)
        s.add(*fs)
        return s.check() == z3.unsat

    def _bound(self, P, key, maximize):
        o = z3.Optimize()
        o.set('timeout', self.zt)
        o.add(P)
        (o.maximize if maximize else o.minimize)(key)
        if o.check() != z3.sat:
            return None
        return o.model().eval(key, model_completion=True).as_long()

    def z_word(self, X, lo, m, P, v):
        """Describe predicate P(v) over an m-bit word as a C comparison; every candidate is
        PROVED equivalent to P by z3 before it is returned."""
        Z = z3
        if self._unsat(P):
            return num(0)
        if self._unsat(Z.Not(P)):
            return num(1)
        if m == 1:
            b = self.view(X, lo, 1)
            return b if self._unsat(Z.Xor(P, v == 1)) else E('un', [b], v='!')
        full, sig = 1 << m, 1 << (m - 1)
        sok = lo == 0 and m in STDW
        umin, umax = self._bound(P, v, False), self._bound(P, v, True)
        if umin is None or umax is None:
            return None
        if umin == umax:
            return E('bin', [self.view(X, lo, m, eq=True), num(umin)], v='==')
        nmin, nmax = self._bound(Z.Not(P), v, False), self._bound(Z.Not(P), v, True)
        if nmin is not None and nmin == nmax:
            return E('bin', [self.view(X, lo, m, eq=True), num(nmin)], v='!=')
        BV = lambda c: Z.BitVecVal(c, m)
        cand = []
        if self._unsat(Z.Xor(P, Z.And(Z.ULE(BV(umin), v), Z.ULE(v, BV(umax))))):
            cand.append((0, False, umin, umax))
        if sok:
            key = v ^ BV(sig)
            smin, smax = self._bound(P, key, False), self._bound(P, key, True)
            if smin is not None and smax is not None:
                smin, smax = smin ^ sig, smax ^ sig
                smin, smax = (smin - full if smin >= sig else smin), (smax - full if smax >= sig else smax)
                if self._unsat(Z.Xor(P, Z.And(v >= BV(smin & (full - 1)), v <= BV(smax & (full - 1))))):
                    one_sided = smin == -sig or smax == sig - 1
                    cand.append((-1 if one_sided else 1, True, smin, smax))
        if cand:
            cand.sort(key=lambda c: c[0])
            _, sgn, a, b = cand[0]
            return self.build_iv(X, lo, m, sgn, a, b)
        mask = val = 0
        for bpos in range(m):
            bit = Z.Extract(bpos, bpos, v)
            if self._unsat(P, bit == 0):
                mask, val = mask | 1 << bpos, val | 1 << bpos
            elif self._unsat(P, bit == 1):
                mask |= 1 << bpos
        if mask and self._unsat(Z.Xor(P, (v & BV(mask)) == BV(val))):
            return self.cube_expr(X, lo, mask, val)
        if m % 2 == 0 and m >= 4:                        # upper half vs lower half of the same word
            h = m // 2
            for op, f in (('==', Z.Extract(m - 1, h, v) == Z.Extract(h - 1, 0, v)),
                          ('!=', Z.Extract(m - 1, h, v) != Z.Extract(h - 1, 0, v))):
                if self._unsat(Z.Xor(P, f)):
                    return E('bin', [E('slice', [var(X)], v=(lo + m - 1, lo + h)),
                                     E('slice', [var(X)], v=(lo + h - 1, lo))], v=op)
        if nmin is not None and self._unsat(Z.Xor(Z.Not(P), Z.And(Z.ULE(BV(nmin), v), Z.ULE(v, BV(nmax))))):
            V = self.view(X, lo, m)
            parts = []
            if nmin > 0:
                parts.append(E('bin', [V, num(nmin)], v='<'))
            if nmax < full - 1:
                parts.append(E('bin', [V.clone(), num(nmax)], v='>'))
            if parts:
                return parts[0] if len(parts) == 1 else E('bin', parts, v='||')
        return None

    def z_pair(self, X, Y, lo, m, P, x, y):
        Z = z3
        sok = lo == 0 and m in STDW
        cands = [('==', x == y, False), ('!=', x != y, False), ('<', Z.ULT(x, y), False),
                 ('<=', Z.ULE(x, y), False), ('>', Z.UGT(x, y), False), ('>=', Z.UGE(x, y), False),
                 ('<', x < y, True), ('<=', x <= y, True), ('>', x > y, True), ('>=', x >= y, True)]
        for op, f, sgn in cands:
            if sgn and not sok:
                continue
            if self._unsat(Z.Xor(P, f)):
                eq = op in ('==', '!=')
                return E('bin', [self.view(X, lo, m, sgn, eq), self.view(Y, lo, m, sgn, eq)], v=op)
        return None

    @staticmethod
    def lut_terms(x):
        return list(x.a[1].a) if x.a[1].k == 'concat' else [x.a[1]]

    def collapse_cone(self, root):
        """Rebuild the bit-blasted network feeding `root` as a z3 formula over one input word
        (or two equal-width words) and recover the word-level C operation."""
        leaves, lidx = [], {}

        def gather(x, d=0):
            if d > 40:
                raise _Unsup()
            k = x.k
            if k == 'num':
                return
            if k == 'var':
                if x.v not in self.net:
                    raise _Unsup()
                gather(self.net[x.v], d + 1)
            elif k == 'bit':
                X, kk = x.a
                if X.k != 'var' or not is_num(kk) or len(self.defs.get(X.v, [])) > 1 or X.v in self.net:
                    raise _Unsup()
                key = ('b', X.v, kk.v)
                if key not in lidx:
                    lidx[key] = len(leaves)
                    leaves.append(key)
            elif k == 'lut':
                if x.a[0].k != 'num' or not isinstance(x.a[0].v, int):
                    raise _Unsup()
                for t in self.lut_terms(x):
                    gather(t, d + 1)
            elif k == 'cast' and int_info(x.t) and int_info(x.t)[0] == 1:
                gather(x.a[0], d + 1)
            elif k == 'un' and x.v == '!':
                gather(x.a[0], d + 1)
            elif k == 'bin' and x.v in ('&', '|', '^', '&&', '||'):
                gather(x.a[0], d + 1)
                gather(x.a[1], d + 1)
            else:
                raise _Unsup()
        try:
            gather(root)
        except _Unsup:
            return None
        words = OrderedDict()
        for _, X, k in leaves:
            words.setdefault(X, []).append(k)
        infos = []
        for X, ks in words.items():
            ks = sorted(ks)
            if ks != list(range(ks[0], ks[0] + len(ks))) or len(ks) > 64:
                return None
            infos.append((X, ks[0], len(ks)))
        if len(infos) == 1:
            pass
        elif not (len(infos) == 2 and infos[0][1:] == infos[1][1:]):
            return None
        lo, m = infos[0][1], infos[0][2]
        vs = {X: z3.BitVec('w_%d' % i, m) for i, (X, _, _) in enumerate(infos)}
        memo = {}

        def zv(x):                                   # -> BitVec(1)
            k = x.k
            if k == 'num':
                return z3.BitVecVal(1 if x.v else 0, 1)
            if k == 'var':
                if x.v not in memo:
                    memo[x.v] = zv(self.net[x.v])
                return memo[x.v]
            if k == 'bit':
                bpos = x.a[1].v - lo
                return z3.Extract(bpos, bpos, vs[x.a[0].v])
            if k == 'lut':
                terms = [zv(t) for t in self.lut_terms(x)]
                n = len(terms)
                if n > 10:
                    raise _Unsup()
                L = 1 << n
                idx = z3.Concat(*terms) if n > 1 else terms[0]
                tab = z3.BitVecVal(x.a[0].v & ((1 << L) - 1), L)
                return z3.Extract(0, 0, z3.LShR(tab, z3.ZeroExt(L - n, idx)))
            if k == 'cast':
                return zv(x.a[0])
            if k == 'un':
                return ~zv(x.a[0])
            a, c = zv(x.a[0]), zv(x.a[1])
            return {'&': a & c, '&&': a & c, '|': a | c, '||': a | c, '^': a ^ c}[x.v]
        try:
            P = zv(root) == 1
        except _Unsup:
            return None
        if len(infos) == 1:
            return self.z_word(infos[0][0], lo, m, P, vs[infos[0][0]])
        return self.z_pair(infos[0][0], infos[1][0], lo, m, P, vs[infos[0][0]], vs[infos[1][0]])

    def pass_lut(self):
        self.net = {}
        for op in self.all_ops():
            if (op.kind == 'assign' and op.dst and op.rhs is not None and op.rhs.k in ('lut', 'bit')
                    and len(self.defs.get(op.dst, [])) == 1):
                self.net[op.dst] = op.rhs.clone()
        for op in self.all_ops():
            if op.kind != 'assign' or op.rhs is None or op.rhs.k != 'lut':
                continue
            new = self.collapse_cone(op.rhs) if z3 is not None else None
            if new is not None:
                op.rhs = self.norm(new, op)
                op.rules.append(('SEMANTICALLY_EQUIVALENT', 'bit-network -> word-level op (z3-proved)'))
            elif op.rhs.k == 'lut' and op.rhs.a[1].k == 'concat':
                op.rhs = E('lut', [op.rhs.a[0], E('concat', self.regroup(op.rhs.a[1].a))])

    # ------------------------------------------------------------------ aliases
    def self_inc(self, v, e, depth=0):
        for n in walk(e):
            if n.k == 'bin' and n.v in '+-' and ((n.a[0].k == 'var' and n.a[0].v == v and is_num(n.a[1]))
                                                  or (n.a[1].k == 'var' and n.a[1].v == v and is_num(n.a[0]))):
                return True
        if depth < 4:
            for n in walk(e):
                if n.k == 'var' and n.v != v:
                    d = self.res(n.v)
                    if d is not None and self.self_inc(v, d, depth + 1):
                        return True
        return False

    def infer_aliases(self):
        self.alias.update(self.manual_alias)
        if self.level < 3:
            return
        cands = []
        for op in self.all_ops():
            es = ([op.rhs] if op.rhs is not None else []) + ([op.mem[1]] if op.mem else [])
            for e in es:
                for n in walk(e):
                    if n.k == 'load':
                        for m in walk(n.a[1]):
                            if m.k == 'var' and m.v not in cands:
                                cands.append(m.v)
            if op.mem:
                for m in walk(op.mem[1]):
                    if m.k == 'var' and m.v not in cands:
                        cands.append(m.v)
        used = set(self.defs) | set(self.uses) | set(self.alias.values())
        names = [c for c in 'ijklmnpqrst' if c not in used]
        for v in cands:
            if v in self.alias or not self.defs.get(v):
                continue
            if any(d.rhs is not None and self.self_inc(v, d.rhs) for d in self.defs[v]) and names:
                self.alias[v] = names.pop(0)
                self.stats['alias:INFERRED'] += 1

    # ------------------------------------------------------------------ guards
    @staticmethod
    def clean_guard(lab):
        t = lab.replace('\n', ' ').replace('\\n', ' ').replace('\\l', ' ').replace('\\r', ' ').strip()
        t = re.sub(r'^\s*if\s*\((.*)\)\s*$', r'\1', t)
        if t.startswith('[') and t.endswith(']'):
            t = t[1:-1].strip()
        return t

    def mark_guard_deps(self, v, src, seen=None):
        if seen is None:
            seen = set()
        if v in seen:
            return
        seen.add(v)
        if v not in self.defs:
            return
        self.guard_occ[v] += 1
        self.guard_src[v].add(src)
        for d in self.defs[v]:
            if d.rhs is None:
                continue
            for x in vars_of(d.rhs):
                self.mark_guard_deps(x, src, seen)

    def parse_guards(self):
        for ed in self.edges:
            ed.graw = ed.attrs.get('label', '')
            t = self.clean_guard(ed.graw)
            ed.gtext, ed.gexpr = t, None
            if not t:
                continue
            e = None
            if t.upper() in ('T', 'F', 'TRUE', 'FALSE'):
                br = next((o for o in self.states[ed.src].ops if o.kind == 'branch' and o.rhs is not None), None)
                if br is not None:
                    e = br.rhs.clone()
                    if t.upper() in ('F', 'FALSE'):
                        e = E('un', [e], v='!')
                    self.branch_used.add(br)
            if e is None:
                try:
                    e = parse_expr(t)
                except Exception:
                    continue
            e = self.norm(e, Op(ed.src, -1, t))
            ed.gexpr = e
            for v in set(vars_of(e)):
                self.mark_guard_deps(v, ed.src)
        for br in self.branch_used:
            br.hidden = 'encoded in edge guards'

    def guard_inline(self, e, ed, depth=0):
        if e.k == 'var':
            ds = self.defs.get(e.v, [])
            if depth < 4 and len(ds) == 1:
                d = ds[0]
                if (d.kind == 'assign' and self.is_temp(e.v) and d.rhs is not None and self.pure(d.rhs)
                        and d.rhs.k != 'addr' and esize(d.rhs) <= self.max_inline
                        and (self.inline_loads or not self.has_load(d.rhs))):
                    ed.gprov.add(e.v)
                    return self.guard_inline(d.rhs.clone(), ed, depth + 1)
            return e
        e.a = [self.guard_inline(x, ed, depth) for x in e.a]
        return e

    def finish_guards(self):
        fm = self.fmt()
        for ed in self.edges:
            if ed.gexpr is None:
                continue
            e = ed.gexpr.clone()
            if self.level >= 2:
                e = self.norm(self.guard_inline(e, ed))
            ed.gtext = fm(e)

    # ------------------------------------------------------------------ inlining / display
    def decide_inline(self):
        pinned = set()
        for op in self.all_ops():
            for e in ([op.rhs] if op.rhs is not None else []) + (list(op.mem[:2]) if op.mem else []):
                for n in walk(e):
                    if n.k == 'concat':
                        pinned.update(c.v for c in n.a if c.k == 'var')
        absorbed = {}
        for v, dops in self.defs.items():
            if len(dops) != 1 or self.level < 2:
                continue
            d = dops[0]
            if d.kind != 'assign' or not self.is_temp(v) or d.rhs is None or d.pred is not None:
                continue
            if self.occ[v] != 1 or self.guard_occ.get(v) or v in pinned:
                continue
            us = self.uses.get(v, [])
            if len(us) != 1:
                continue
            u = us[0]
            if u is d or u.state != d.state or u.idx <= d.idx:
                continue
            r = d.rhs
            if not self.pure(r) or esize(r) > self.max_inline or r.k in ('lut', 'addr'):
                continue
            hl = self.has_load(r)
            if hl and not self.inline_loads:
                continue
            dv = set(vars_of(r))
            if any((o2.dst and o2.dst in dv) or (hl and o2.kind == 'store')
                   for o2 in self.states[d.state].ops[d.idx + 1:u.idx]):
                continue
            absorbed[v] = d
        self.inl = absorbed
        for d in absorbed.values():
            d.hidden = 'inlined into consumer'
        for op in self.all_ops():
            if op.hidden or op.kind != 'assign' or op.rhs is None or not op.dst:
                continue
            if self.occ[op.dst] != 0 or self.guard_occ.get(op.dst):
                continue
            if op.rhs.k == 'addr' and self.hide_addr and self.level >= 1:
                op.hidden = 'folded into memory access'
            elif op.dst in self.net and op.dst in self.orig_used:
                op.hidden = 'folded into bit-vector / word-level logic'

    def expand(self, e, op):
        if e.k == 'var' and e.v in self.inl:
            d = self.inl[e.v]
            op.prov_vars.add(e.v)
            op.prov_vars.update(d.via)
            op.prov_states.add(d.state)
            return self.expand(d.rhs.clone(), op)
        return E(e.k, [self.expand(x, op) for x in e.a], e.v, e.t)

    def build_display(self):
        for op in self.all_ops():
            if op.dst:
                op.prov_vars.add(op.dst)
            op.prov_vars.update(op.via)
            op.prov_states.add(op.state)
            if op.hidden:
                continue
            if op.rhs is not None:
                op.drhs = self.norm(self.expand(op.rhs, op))
            if op.mem:
                op.dmem = (self.expand(op.mem[0], op), self.expand(op.mem[1], op), op.mem[2])

    def op_text(self, op):
        fm = self.fmt()
        if op.kind == 'raw':
            return op.raw
        pre = ('if (%s) ' % fm(op.pred)) if op.pred is not None else ''
        r = op.drhs if op.drhs is not None else op.rhs
        if op.kind == 'branch':
            return 'if (%s)' % fm(r)
        if op.kind == 'store':
            b, i, _ = op.dmem if op.dmem else op.mem
            if self.level >= 3:
                return "%s%s[%s] := %s" % (pre, fm(b, 13), fm(i), fm(r))
            return "%sSTORE(%s, %s, %s)" % (pre, fm(b), fm(i), fm(r))
        if op.kind == 'assign':
            return "%s%s := %s" % (pre, fm(op.lhs), fm(r))
        return pre + fm(r)

    # ------------------------------------------------------------------ dependencies / io
    def compute_deps(self):
        defs_orig = defaultdict(list)
        for op in self.all_ops():
            if op.dst:
                defs_orig[op.dst].append(op)
        for op in self.all_ops():
            for v in sorted(op.orig_uses):
                ds = [d for d in defs_orig.get(v, []) if d is not op]
                same = [d for d in ds if d.state == op.state and d.idx < op.idx]
                for d in ([same[-1]] if same else ds):
                    op.deps.append((v, d.state, d.idx, d.state != op.state))

    def state_io(self):
        io = {}
        for st in self.states.values():
            defined = {o.dst for o in st.ops if o.dst}
            local, outs = [], []
            for v in sorted(defined):
                us = {o.state for o in self.uses.get(v, [])} | self.guard_src.get(v, set())
                if us and us <= {st.id}:
                    local.append(v)
                elif us:
                    outs.append(v)
            ins, ext = [], []
            for o in st.ops:
                for v in self.use_vars(o):
                    if v in defined:
                        continue
                    tgt = ins if v in self.defs else ext
                    if v not in tgt:
                        tgt.append(v)
            io[st.id] = {'inputs': ins, 'external': ext, 'outputs': outs, 'local': local}
        return io

    # ------------------------------------------------------------------ graph analysis (networkx)
    def analyze_graph(self):
        G = nx.MultiDiGraph()
        G.add_nodes_from(self.states)
        for e in self.edges:
            G.add_edge(e.src, e.dst, key=e.order)
        self.G = G
        self.out_e, self.in_e = defaultdict(list), defaultdict(list)
        for e in self.edges:
            self.out_e[e.src].append(e)
            self.in_e[e.dst].append(e)
        D = nx.DiGraph(G)
        ids = list(self.states)
        entry = next((n for n in ids if G.in_degree(n) == 0), ids[0] if ids else None)
        idom = nx.immediate_dominators(D, entry) if entry is not None else {}

        def dominates(h, u):
            x = u
            while True:
                if x == h:
                    return True
                p = idom.get(x)
                if p is None or p == x:
                    return False
                x = p
        backs = {(u, h) for u, h in D.edges if u in idom and h in idom and dominates(h, u)}
        for e in self.edges:
            e.back = (e.src, e.dst) in backs
        self.loops = []
        for u, h in sorted(backs, key=lambda t: self.states[t[1]].order):
            body = {h, u}
            if u != h:
                H = D.copy()
                H.remove_node(h)
                body |= nx.ancestors(H, u)
            self.loops.append({'header': h, 'latch': u, 'body': sorted(body, key=lambda s: self.states[s].order)})
        visited, traces = set(), []

        def is_head(s):
            ie = self.in_e[s]
            return not (len(ie) == 1 and len(self.out_e[ie[0].src]) == 1 and ie[0].src != s)

        def chain(s):
            ch, cur = [s], s
            visited.add(s)
            while len(self.out_e[cur]) == 1:
                nxt = self.out_e[cur][0].dst
                if nxt in visited or nxt == cur or len(self.in_e[nxt]) != 1:
                    break
                ch.append(nxt)
                visited.add(nxt)
                cur = nxt
            return ch
        for s in ids:
            if s not in visited and is_head(s):
                traces.append(chain(s))
        for s in ids:
            if s not in visited:
                traces.append(chain(s))
        self.traces = traces
        self.trace_of = {s: i for i, ch in enumerate(traces) for s in ch}

    # ------------------------------------------------------------------ driver
    def run(self):
        self.parse_ops()
        for op in self.all_ops():
            self.orig_used |= op.orig_uses
            for e in ([op.lhs] if op.lhs is not None else []) + ([op.rhs] if op.rhs is not None else []):
                for n in walk(e):
                    if n.k == 'deref' and strip_casts(n.a[0]).k == 'var':
                        self.deref_vars.add(strip_casts(n.a[0]).v)
        self.index()
        self.pass_normalize()
        self.pass_normalize()
        if self.level >= 1:
            self.pass_memory_ops()
            self.pass_normalize()
            self.index()
        if self.bitvec:
            self.pass_lut()
            self.index()
        self.infer_aliases()
        self.parse_guards()
        self.decide_inline()
        self.build_display()
        self.finish_guards()
        self.compute_deps()
        self.analyze_graph()
        for op in self.all_ops():
            for r in op.rules:
                self.stats['rule:' + r[0]] += 1
        return self

    # ------------------------------------------------------------------ output
    @staticmethod
    def esc(s):
        return s.replace('\\', '\\\\').replace('"', '\\"').replace('\n', ' ')

    def lab(self, lines):
        if self.plain:
            return '\\n'.join(self.esc(x) for x in lines)
        return '\\l'.join(self.esc(x) for x in lines) + '\\l'

    @staticmethod
    def q(s):
        return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'

    def op_suffix(self, op, deps, prov):
        out, fm = '', self.fmt()
        if deps and op.kind != 'raw':
            uv = []
            for v in self.use_vars(op):
                if v not in uv:
                    uv.append(v)
            if uv:
                out += '   <- ' + ', '.join(fm(var(v)) for v in uv)
        if prov:
            out += '   [%s | %s]' % (','.join(sorted(self.states[s].name for s in op.prov_states)),
                                      ','.join(sorted(op.prov_vars)))
        return out

    def state_lines(self, st, deps, prov, io):
        head = st.name + (('  (BB%s)' % st.bb) if st.bb else '')
        lines = [head, '-' * max(8, len(head))]
        fm = self.fmt()
        if io:
            d = self._io[st.id]
            if d['inputs'] or d['external']:
                lines.append('in : ' + ', '.join(fm(var(v)) for v in d['inputs'] + d['external']))
        for op in st.ops:
            if not op.hidden:
                lines.append(self.op_text(op) + self.op_suffix(op, deps, prov))
        if io and self._io[st.id]['outputs']:
            lines.append('out: ' + ', '.join(fm(var(v)) for v in self._io[st.id]['outputs']))
        return lines

    def edge_attrs(self, ed, src, dst, label):
        attrs = {k: v for k, v in ed.attrs.items() if k != 'label'}
        if self.plain:
            attrs = {}
        elif ed.back:
            attrs.setdefault('style', 'dashed')
        if label:
            attrs['label'] = label
        parts = ['%s=%s' % (k, self.q(v)) for k, v in attrs.items()]
        if ed.graw and ed.graw != label and not self.plain:
            parts.append('tooltip=%s' % self.q('orig: ' + ed.graw))
        head = '%s -> %s' % (self.q(src), self.q(dst))
        return head + (' [%s];' % ', '.join(parts) if parts else ';')

    def header(self, title):
        out = ['digraph %s {' % self.q(title), '  rankdir=TB;']
        out += ['  node [shape=box];'] if self.plain else \
            ['  node [shape=box, fontname="Courier", fontsize=10];', '  edge [fontname="Courier", fontsize=10];']
        for lp in self.loops:
            out.append('  // LOOP header=%s latch=%s body=[%s]' % (
                self.states[lp['header']].name, self.states[lp['latch']].name,
                ', '.join(self.states[s].name for s in lp['body'])))
        return out

    def emit_state(self, deps=False, prov=False, io=False, clusters=True):
        if io:
            self._io = self.state_io()
        out = self.header((self.g.name or 'FSM') + '_clean')
        headers = {lp['header'] for lp in self.loops}

        def node(st, ind='  '):
            extra = ', peripheries=2' if (st.id in headers and not self.plain) else ''
            for k in (() if self.plain else ('color', 'shape', 'style')):
                if k in st.attrs:
                    extra += ', %s=%s' % (k, self.q(st.attrs[k]))
            return '%s%s [label="%s"%s];' % (ind, self.q(st.id), self.lab(self.state_lines(st, deps, prov, io)), extra)
        done = set()
        if clusters and not self.plain:
            for i, ch in enumerate(self.traces):
                if len(ch) < 2:
                    continue
                out += ['  subgraph cluster_T%d {' % (i + 1), '    label="T%d"; style=dashed; color=gray;' % (i + 1)]
                out += [node(self.states[s], '    ') for s in ch]
                out.append('  }')
                done.update(ch)
        out += [node(st) for st in self.states.values() if st.id not in done]
        out += ['  ' + self.edge_attrs(ed, ed.src, ed.dst, ed.gtext) for ed in self.edges]
        out.append('}')
        return '\n'.join(out) + '\n'

    def emit_trace(self):
        fm = self.fmt()
        out = self.header((self.g.name or 'FSM') + '_traces')
        headers = {lp['header'] for lp in self.loops}
        for i, ch in enumerate(self.traces):
            reads, comps, writes = [], [], []
            for s in ch:
                for op in self.states[s].ops:
                    if op.hidden:
                        continue
                    for e in ([op.drhs] if op.drhs is not None else []) + (list(op.dmem[:2]) if op.dmem else []):
                        for n in walk(e):
                            if n.k == 'load' and fm(n) not in reads:
                                reads.append(fm(n))
                    if op.kind == 'store':
                        writes.append(self.op_text(op))
                    elif not (op.drhs is not None and op.drhs.k == 'load'):
                        comps.append(self.op_text(op))
            lines = ['T%d' % (i + 1), ' -> '.join(self.states[s].name for s in ch), '-' * 10]
            for title, items in (('Reads:', reads), ('Computes:', comps), ('Writes:', writes)):
                if items:
                    lines += [title] + ['  ' + x for x in items]
            extra = ', peripheries=2' if (any(s in headers for s in ch) and not self.plain) else ''
            out.append('  %s [label="%s"%s];' % (self.q('T%d' % (i + 1)), self.lab(lines), extra))
        for ed in self.edges:
            a, b = self.trace_of[ed.src], self.trace_of[ed.dst]
            if a != b or ed.back:
                out.append('  ' + self.edge_attrs(ed, 'T%d' % (a + 1), 'T%d' % (b + 1), ed.gtext))
        out.append('}')
        return '\n'.join(out) + '\n'

    def emit_text(self, view='state', deps=False, prov=False, io=False):
        if io:
            self._io = self.state_io()
        out = []
        if view == 'trace':
            for i, ch in enumerate(self.traces):
                out.append('T%d: %s' % (i + 1, ' -> '.join(self.states[s].name for s in ch)))
                for s in ch:
                    out += ['  [%s] %s' % (self.states[s].name, self.op_text(op)) for op in self.states[s].ops if not op.hidden]
                for s in ch:
                    for ed in self.out_e[s]:
                        if self.trace_of[ed.dst] != i or ed.back:
                            out.append('  exit %s -> %s%s' % (self.states[s].name, self.states[ed.dst].name,
                                                              (' if ' + ed.gtext) if ed.gtext else ''))
                out.append('')
            return '\n'.join(out)
        for st in self.states.values():
            lines = self.state_lines(st, deps, prov, io)
            out.append(lines[0])
            out += ['  ' + ln for ln in lines[2:]]
            for ed in self.out_e[st.id]:
                out.append('  -> %s%s%s' % (self.states[ed.dst].name, (' if ' + ed.gtext) if ed.gtext else '',
                                            '  (loop back-edge)' if ed.back else ''))
            out.append('')
        return '\n'.join(out)

    def to_json(self):
        fm, raw_fm, io = self.fmt(), Fmt(clike=False), self.state_io()

        def norm_text(op):
            if op.kind == 'store':
                return "STORE(%s, %s, %s)" % (raw_fm(op.mem[0]), raw_fm(op.mem[1]), raw_fm(op.rhs))
            if op.kind == 'assign':
                return "%s := %s" % (raw_fm(op.lhs), raw_fm(op.rhs))
            return raw_fm(op.rhs) if op.rhs is not None else op.raw
        states = []
        for st in self.states.values():
            ops = [{'index': op.idx, 'raw': op.raw, 'kind': op.kind, 'parse_error': op.err,
                    'normalized': norm_text(op), 'display': None if op.hidden else self.op_text(op),
                    'hidden': op.hidden, 'defines': op.dst, 'uses_original': sorted(op.orig_uses),
                    'uses_semantic': sorted(set(self.use_vars(op))), 'rules': [list(r) for r in op.rules],
                    'folded_temps': sorted(op.via),
                    'provenance': {'vars': sorted(op.prov_vars),
                                   'states': sorted(self.states[s].name for s in op.prov_states)},
                    'data_deps': [{'var': v, 'def_state': self.states[s].name, 'def_op': i, 'cross_state': c}
                                  for v, s, i, c in op.deps]} for op in st.ops]
            states.append({'id': st.id, 'name': st.name, 'bb': st.bb, 'ops': ops, 'io': io[st.id]})
        return {'level': self.level, 'states': states,
                'edges': [{'src': e.src, 'dst': e.dst, 'original_label': e.graw, 'guard': e.gtext,
                           'back_edge': e.back, 'attrs': e.attrs} for e in self.edges],
                'traces': [[self.states[s].name for s in ch] for ch in self.traces],
                'loops': [{'header': self.states[l['header']].name, 'latch': self.states[l['latch']].name,
                           'body': [self.states[s].name for s in l['body']]} for l in self.loops],
                'aliases': self.alias, 'memory_objects': sorted(self.memobjs)}


# =============================================================================
# 8. CLI
# =============================================================================

DEMO = r'''
digraph FSM {
  S_0 [label="S_0 \n BB0 \n _10104 = 0;\l"];
  S_1 [label="S_1 \n BB1 \n _10128 = _10104 < 16;\l"];
  S_2 [label="S_2 \n BB2 \n _10105 = ((unsigned char*)a) + _10104;\l_10106 = *((unsigned char*)(_10105));\l_10107 = ((unsigned char*)b) + _10104;\l_10108 = *((unsigned char*)(_10107));\l_10109 = _10108 * _10106;\l"];
  S_3 [label="S_3 \n BB2 \n _10173 = ((unsigned int)_10109 >> 3) & 1;\l_10172 = ((unsigned int)_10109 >> 2) & 1;\l_10171 = ((unsigned int)_10109 >> 1) & 1;\l_10170 = ((unsigned int)_10109) % 2;\l_10174 = (33825LLU >> (((_10173)<<3) | ((_10172)<<2) | ((_10171)<<1) | (_10170))) & 1;\l"];
  S_4 [label="S_4 \n BB2 \n _10114 = ((unsigned char*)c) + _10104;\l*((unsigned char*)(_10114)) = _10174;\l_10116 = _10104 + 1U;\l_10104 = _10116;\l"];
  S_5 [label="S_5 \n BB3 \n"];
  S_0 -> S_1; S_1 -> S_2 [label="_10128"]; S_1 -> S_5 [label="!_10128"];
  S_2 -> S_3; S_3 -> S_4; S_4 -> S_1;
}
'''


def list_rules():
    print("%-22s %-24s %-26s -> %s" % ('rule', 'category', 'pattern', 'replacement'))
    for r in RULES:
        print("%-22s %-24s %-26s -> %s" % (r.name, r.cat, r.pat_src if r.pat_src else '(node inspector)', r.rep_src))


def main(argv=None):
    ap = argparse.ArgumentParser(description="Bambu FSM .dot cleaner (rewrite-system version)")
    ap.add_argument('input', nargs='?', help="Bambu FSM .dot ('-' for stdin)")
    ap.add_argument('-o', '--output')
    ap.add_argument('--view', choices=('state', 'trace'), default='state')
    ap.add_argument('--format', choices=('dot', 'text'), default='dot')
    ap.add_argument('--plain', action='store_true', help="DOT without styling/tooltips/clusters/\\l escapes")
    ap.add_argument('--level', type=int, choices=(0, 1, 2, 3), default=2)
    ap.add_argument('--aggressive', action='store_true', help="same as --level 3")
    ap.add_argument('--deps', action='store_true')
    ap.add_argument('--provenance', action='store_true')
    ap.add_argument('--io', action='store_true')
    ap.add_argument('--json')
    ap.add_argument('--keep-loads', action='store_true')
    ap.add_argument('--show-hidden', action='store_true')
    ap.add_argument('--max-inline', type=int, default=12)
    ap.add_argument('--temp-regex', default=r'^_\d+(?:_\w+)?$')
    ap.add_argument('--alias', action='append', default=[], metavar='VAR=NAME')
    ap.add_argument('--var-width', action='append', default=[], metavar='VAR=BITS',
                    help="declare the bit width of a variable, e.g. --var-width n=32 --var-width x=64")
    ap.add_argument('--default-width', type=int, default=32,
                    help="assumed bit width of variables with unknown type (default 32)")
    ap.add_argument('--no-bitvec', action='store_true', help="disable bit-vector / LUT / z3 recovery")
    ap.add_argument('--no-clusters', action='store_true')
    ap.add_argument('--z3-timeout', type=int, default=5000, help="ms per solver call")
    ap.add_argument('--stats', action='store_true')
    ap.add_argument('--list-rules', action='store_true')
    ap.add_argument('--demo', action='store_true')
    args = ap.parse_args(argv)

    if args.list_rules:
        list_rules()
        return 0
    if args.demo:
        text = DEMO
    elif args.input:
        text = sys.stdin.read() if args.input == '-' else open(args.input, encoding='utf-8', errors='replace').read()
    else:
        ap.error("input .dot required (or --demo / --list-rules)")
    aliases = {}
    for a in args.alias:
        if '=' not in a:
            ap.error("--alias expects VAR=NAME")
        k, v = a.split('=', 1)
        aliases[k.strip()] = v.strip()
    widths = {}
    for a in args.var_width:
        if '=' not in a:
            ap.error("--var-width expects VAR=BITS")
        k, v = a.split('=', 1)
        widths[k.strip()] = int(v)
    if z3 is None and not args.no_bitvec:
        sys.stderr.write("note: z3-solver not installed; word-level recovery disabled (pip install z3-solver)\n")

    try:
        g = load_dot(text)
    except Exception as ex:
        sys.exit("DOT parse error: %s" % ex)
    c = Cleaner(g, level=args.level, aggressive=args.aggressive, temp_re=args.temp_regex,
                max_inline=args.max_inline, inline_loads=not args.keep_loads, hide_addr=not args.show_hidden,
                aliases=aliases, bitvec=not args.no_bitvec, ztimeout=args.z3_timeout,
                default_width=args.default_width, var_widths=widths).run()
    c.plain = args.plain
    if args.format == 'text':
        out = c.emit_text(args.view, deps=args.deps, prov=args.provenance, io=args.io)
    elif args.view == 'trace':
        out = c.emit_trace()
    else:
        out = c.emit_state(deps=args.deps, prov=args.provenance, io=args.io,
                           clusters=not (args.no_clusters or args.plain))
    if args.output and args.output != '-':
        with open(args.output, 'w', encoding='utf-8') as f:
            f.write(out)
    else:
        sys.stdout.write(out)
    if args.json:
        with open(args.json, 'w', encoding='utf-8') as f:
            json.dump(c.to_json(), f, indent=2, default=list)
    if args.stats or c.parse_errors:
        sys.stderr.write("states=%d edges=%d ops=%d hidden=%d parse_errors=%d level=%d\n" % (
            len(c.states), len(c.edges), sum(len(s.ops) for s in c.states.values()),
            sum(1 for o in c.all_ops() if o.hidden), c.parse_errors, c.level))
        for k, v in sorted(c.stats.items()):
            sys.stderr.write("  %-36s %d\n" % (k, v))
    return 0


if __name__ == '__main__':
    sys.exit(main())
