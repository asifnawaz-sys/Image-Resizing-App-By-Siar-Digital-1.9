#!/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
#  Siar Digital Image Resizer — Launch Script
#  Usage:  ./run.sh
# ─────────────────────────────────────────────────────────────────────────────

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VENV_DIR="$SCRIPT_DIR/venv"

# Activate venv if it exists, otherwise use system python
if [ -d "$VENV_DIR" ]; then
    source "$VENV_DIR/bin/activate"
else
    echo "⚠ Virtual environment not found. Run ./install.sh first."
    echo "  Trying system Python..."
fi

cd "$SCRIPT_DIR"
python3 image_resizer.py "$@"
