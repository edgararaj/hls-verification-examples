
import re
import sys
from pathlib import Path

source = Path(sys.argv[1])
destination = Path(sys.argv[2])
prefix = sys.argv[3]

verilog = source.read_text()

# Find all module declarations in the source file.
module_names = re.findall(
    r'^\s*module\s+(?:automatic\s+)?([a-zA-Z_$][a-zA-Z0-9_$]*)',
    verilog,
    flags=re.MULTILINE
)

if not module_names:
    raise RuntimeError(f"No module declarations found in {source}")

# Rename module declarations and every reference to those modules.
for name in sorted(module_names, key=len, reverse=True):
    new_name = prefix + name

    verilog = re.sub(
        rf'(?<![a-zA-Z0-9_$]){re.escape(name)}(?![a-zA-Z0-9_$])',
        new_name,
        verilog
    )

destination.write_text(verilog)

print("Renamed modules:")
for name in module_names:
    print(f"  {name} -> {prefix}{name}")

print(f"\nWritten to: {destination}")
