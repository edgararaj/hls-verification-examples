# HLS Verification Examples

A collection of examples and experiments exploring the sequential equivalence between high-level C/C++ specifications and their corresponding RTL implementations generated through High-Level Synthesis (HLS).

## Examples

- **CHStone**: A collection of 13 examples for high-level synthesis (HLS) of C programs.
  - `dfadd` (verified)
- **custom**: Custom-made examples focusing on basic compiler optimizations, such as loop elimination and nested-if merging.

## Sequential Equivalence

All examples shown here aim to prove the sequential equivalence between RTL synthesized from a C specification by Bambu HLS and a custom, hand-written gold reference based directly on that specification.
The specific property being checked is:
```verilog
if (done_g && done_r) begin
    assert(final_wd_g == final_wd_d);
    assert(ret_g == ret_r);
end
```
Here, `done_g` and `done_r` indicate whether the circuits have completed, `final_wd_g` and `final_wd_d` represent their final memory states, and `ret_g` and `ret_r` are their return values.

## File Glossary

Inside each example directory, you will find the following files:
- **`spec.c`**: C specification of the algorithm.
- **`spec.v`**: RTL implementation synthesized from the C specification.
- **`gold.v`**: Gold reference RTL, manually or automatically derived from the C specification (currently generated using GenAI).
- **`spec.sby`**: SymbiYosys (SBY) configuration file.
- **`tb.v`**: Verification harness containing the product circuit (miter) of the gold and DUT implementations, together with the assertions defining the sequential equivalence property.

## TODOS

- Consider cases where one of the circuits may not terminate, as in `custom/infinite_loop_even_n`. This example contains a subtle bug in the gold reference that causes it not to terminate for even values of `n`, making the sequential equivalence property above vacuously true.

