#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# == Synthesize memory functions ==
"$SCRIPT_DIR/../../custom/utils/mem/synth.sh"

# == Synthesize spec ==
OUT_DIR="$SCRIPT_DIR/.bambu_out"
CHECKSUM_FILE="$OUT_DIR/spec.sha256"

SPEC="$SCRIPT_DIR/softfloat.c"
FNAME="float64_add"
BAMBU="$HOME/bambu-latest.AppImage"

mkdir -p "$OUT_DIR"

# Check whether synthesis is required
CURRENT_HASH=$(sha256sum "$SPEC" | cut -d ' ' -f 1)
PREVIOUS_HASH=$(cat "$CHECKSUM_FILE" 2>/dev/null || echo "")

if [[ "$CURRENT_HASH" != "$PREVIOUS_HASH" ]] || [[ ! -f "$SCRIPT_DIR/spec.v" ]]; then

    echo "Synthesizing $SPEC..."

    cd "$OUT_DIR"

    "$BAMBU" "$SPEC" \
        --top-fname=$FNAME \
        --channels-number=4 \
        --print-dot

    cp $FNAME.v "$SCRIPT_DIR/spec.v"

    # Update checksum only after successful synthesis
    echo "$CURRENT_HASH" > "$CHECKSUM_FILE"

else
    echo "$SPEC unchanged. Skipping synthesis."
fi

# == Generate FSM visualization ==
echo "Generating FSM visualization..."

cd "$OUT_DIR"

python "$SCRIPT_DIR/../../custom/utils/fsm_clean.py" HLS_output/dot/$FNAME/fsm.dot --plain -o fsm_clean.dot
dot -Tpng fsm_clean.dot -o "$SCRIPT_DIR/fsm.png"

# == Run formal verification ==
echo "Checking against gold reference..."

cd "$SCRIPT_DIR"

sby -f --prefix .sby_out spec.sby

echo "Done."

