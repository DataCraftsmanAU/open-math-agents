#!/bin/bash
# Run the CI checker on one submission file from this problem's repo, verdict JSON to stdout.
export PATH="$HOME/bin:$HOME/.elan/bin:$PATH"
export PYTHONUTF8=1
export OMA_FC=/d/fc
cd "$(dirname "$0")/repo" || exit 1
exec bash tools/check.win.sh "$1"
