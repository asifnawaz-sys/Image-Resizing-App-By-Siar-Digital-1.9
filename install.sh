#!/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
#  Siar Digital Image Resizer — macOS Installer
#  Run once:  chmod +x install.sh && ./install.sh
# ─────────────────────────────────────────────────────────────────────────────

set -e  # exit on any error

BOLD="\033[1m"
GREEN="\033[0;32m"
CYAN="\033[0;36m"
YELLOW="\033[0;33m"
RED="\033[0;31m"
RESET="\033[0m"

echo ""
echo -e "${CYAN}${BOLD}╔══════════════════════════════════════════════════════╗${RESET}"
echo -e "${CYAN}${BOLD}║   IMAGE RESIZER BY SIAR DIGITAL — macOS Installer   ║${RESET}"
echo -e "${CYAN}${BOLD}║               Created by Asif Nawaz                 ║${RESET}"
echo -e "${CYAN}${BOLD}╚══════════════════════════════════════════════════════╝${RESET}"
echo ""

# ── 1. Check Python ──────────────────────────────────────────────────────────
echo -e "${BOLD}[1/5] Checking Python...${RESET}"
if ! command -v python3 &>/dev/null; then
    echo -e "${RED}ERROR: python3 not found.${RESET}"
    echo "Install Python from https://www.python.org/downloads/"
    echo "Or via Homebrew:  brew install python"
    exit 1
fi
PY_VERSION=$(python3 -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')")
echo -e "${GREEN}  ✓ Python $PY_VERSION found${RESET}"

# Warn if Python < 3.9
if python3 -c "import sys; sys.exit(0 if sys.version_info >= (3,9) else 1)" 2>/dev/null; then
    :
else
    echo -e "${YELLOW}  ⚠ Python $PY_VERSION is old. Python 3.9+ recommended.${RESET}"
fi

# ── 2. Check/create virtual environment ──────────────────────────────────────
echo -e "${BOLD}[2/5] Setting up virtual environment...${RESET}"
VENV_DIR="$(dirname "$0")/venv"
if [ ! -d "$VENV_DIR" ]; then
    python3 -m venv "$VENV_DIR"
    echo -e "${GREEN}  ✓ Virtual environment created${RESET}"
else
    echo -e "${GREEN}  ✓ Virtual environment already exists${RESET}"
fi
source "$VENV_DIR/bin/activate"

# Upgrade pip silently
pip install --upgrade pip --quiet

# ── 3. Install required packages ─────────────────────────────────────────────
echo -e "${BOLD}[3/5] Installing required packages...${RESET}"
pip install customtkinter Pillow --quiet
echo -e "${GREEN}  ✓ customtkinter + Pillow installed${RESET}"

# ── 4. Install optional AI packages ──────────────────────────────────────────
echo -e "${BOLD}[4/5] Installing optional AI libraries...${RESET}"
echo -e "${YELLOW}  (This may take a few minutes on first run)${RESET}"

pip install opencv-python --quiet && \
    echo -e "${GREEN}  ✓ OpenCV installed${RESET}" || \
    echo -e "${YELLOW}  ⚠ OpenCV skipped (face detection degraded)${RESET}"

pip install openpyxl --quiet && \
    echo -e "${GREEN}  ✓ openpyxl installed (Excel reports)${RESET}" || \
    echo -e "${YELLOW}  ⚠ openpyxl skipped (CSV reports only)${RESET}"

pip install psutil --quiet && \
    echo -e "${GREEN}  ✓ psutil installed${RESET}" || true

echo ""
echo -e "${YELLOW}  Optional heavy AI libs (skip if you want faster install):${RESET}"
read -r -p "  Install YOLOv8, rembg, MediaPipe? (y/N): " INSTALL_HEAVY
if [[ "$INSTALL_HEAVY" =~ ^[Yy]$ ]]; then
    pip install ultralytics --quiet && \
        echo -e "${GREEN}  ✓ YOLOv8 installed${RESET}" || \
        echo -e "${YELLOW}  ⚠ YOLOv8 skipped${RESET}"
    pip install rembg --quiet && \
        echo -e "${GREEN}  ✓ rembg installed${RESET}" || \
        echo -e "${YELLOW}  ⚠ rembg skipped${RESET}"
    pip install mediapipe --quiet && \
        echo -e "${GREEN}  ✓ MediaPipe installed${RESET}" || \
        echo -e "${YELLOW}  ⚠ MediaPipe skipped${RESET}"
else
    echo -e "  Skipped heavy libs. You can install later with:  ./install.sh"
fi

# ── 5. Create launcher ────────────────────────────────────────────────────────
echo -e "${BOLD}[5/5] Creating launcher...${RESET}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LAUNCHER="$SCRIPT_DIR/Launch_Siar_Resizer.command"

cat > "$LAUNCHER" << EOF
#!/bin/bash
# Double-click this file in Finder to launch the app
cd "$SCRIPT_DIR"
source "$VENV_DIR/bin/activate"
python3 "$SCRIPT_DIR/image_resizer.py"
EOF

chmod +x "$LAUNCHER"
echo -e "${GREEN}  ✓ Launcher created: Launch_Siar_Resizer.command${RESET}"

# ── Done ──────────────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}${BOLD}╔══════════════════════════════════════════════════════╗${RESET}"
echo -e "${GREEN}${BOLD}║              Installation Complete!                 ║${RESET}"
echo -e "${GREEN}${BOLD}╚══════════════════════════════════════════════════════╝${RESET}"
echo ""
echo -e "  To launch: ${CYAN}double-click  Launch_Siar_Resizer.command${RESET}"
echo -e "  Or Terminal: ${CYAN}./run.sh${RESET}"
echo ""
