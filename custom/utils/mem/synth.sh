#!/bin/bash

CWD="$(pwd)"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

OUT_DIR="$SCRIPT_DIR/.bambu_out"
CHECKSUM_FILE="$OUT_DIR/spec.sha256"

SPEC="$SCRIPT_DIR/mem.c"
BAMBU="$HOME/bambu-latest.AppImage"

mkdir -p "$OUT_DIR"

# Check whether synthesis is required
CURRENT_HASH=$(sha256sum "$SPEC" | cut -d ' ' -f 1)
PREVIOUS_HASH=$(cat "$CHECKSUM_FILE" 2>/dev/null || echo "")

if [[ "$CURRENT_HASH" != "$PREVIOUS_HASH" ]] || [[ ! -f "$SCRIPT_DIR/mri_read_int.v" ]] || [[ ! -f "$SCRIPT_DIR/mwi_write_int.v" ]]; then

	echo "Synthesizing $SPEC..."

	cd "$OUT_DIR"

	"$BAMBU" "$SPEC" --top-fname=read_int --channels-number=4
	python3 "$SCRIPT_DIR/namespace_verilog.py" read_int.v mri_read_int.v mri_
	"$BAMBU" "$SPEC" --top-fname=write_int --channels-number=4
	python3 "$SCRIPT_DIR/namespace_verilog.py" write_int.v mwi_write_int.v mwi_

    # Update checksum only after successful synthesis
    echo "$CURRENT_HASH" > "$CHECKSUM_FILE"

else
    echo "$SPEC unchanged. Skipping synthesis."
fi

cp "$OUT_DIR/mri_read_int.v" $CWD
cp "$OUT_DIR/mwi_write_int.v" $CWD

