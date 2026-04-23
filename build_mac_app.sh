#!/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
#  Siar Digital Image Resizer — Build macOS .app Bundle
#  Creates a standalone .app that anyone can run without Python installed.
#  Usage:  ./build_mac_app.sh
# ─────────────────────────────────────────────────────────────────────────────

set -e
BOLD="\033[1m"
GREEN="\033[0;32m"
CYAN="\033[0;36m"
YELLOW="\033[0;33m"
RED="\033[0;31m"
RESET="\033[0m"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VENV_DIR="$SCRIPT_DIR/venv"
APP_NAME="SiarDigital_ImageResizer"

echo ""
echo -e "${CYAN}${BOLD}Building macOS .app bundle...${RESET}"
echo ""

# Activate venv
if [ -d "$VENV_DIR" ]; then
    source "$VENV_DIR/bin/activate"
else
    echo -e "${RED}Run ./install.sh first!${RESET}"
    exit 1
fi

# Install PyInstaller
echo -e "${BOLD}Installing PyInstaller...${RESET}"
pip install pyinstaller --quiet
echo -e "${GREEN}  ✓ PyInstaller ready${RESET}"

# Build
echo -e "${BOLD}Building app (this takes ~2-3 minutes)...${RESET}"
cd "$SCRIPT_DIR"

pyinstaller \
    --name "$APP_NAME" \
    --windowed \
    --onefile \
    --clean \
    --noconfirm \
    --add-data "requirements.txt:." \
    --hidden-import "customtkinter" \
    --hidden-import "PIL._tkinter_finder" \
    --hidden-import "tkinter" \
    --collect-all "customtkinter" \
    image_resizer.py

echo ""
echo -e "${GREEN}${BOLD}Build complete!${RESET}"
echo -e "  App: ${CYAN}dist/${APP_NAME}.app${RESET}"
echo ""
echo -e "  Drag to /Applications to install system-wide."
echo ""
