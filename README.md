# 🖼️ Image Resizer By Siar Digital
### Advanced Batch Image Resizer — v4.1 — macOS Ready

**Created by Asif Nawaz | Siar Digital 2026**

A professional-grade batch image resizer with AI subject detection, smart background fill, quality guard, and a beautiful dark UI. Fully optimized for macOS — opens instantly with no crash on launch.

---

## ✨ Features

| Feature | Description |
|---|---|
| **Smart Crop (AI)** | Detects faces/bodies and crops to keep the subject perfectly framed |
| **Mirror BG Fill** | Fills empty areas with a blurred mirror of the image — no black bars |
| **AI BG Extend** | Reconstructs extended background for any aspect ratio |
| **Quality Guard** | Auto-reduces quality to keep files ≤ 1.5 MB |
| **Batch Processing** | Process entire folders with sub-folder tree mirroring |
| **Turbo Mode** | Multi-threaded parallel processing for large batches |
| **Audit Report** | CSV + Excel report with per-file stats |
| **13 Presets** | Instagram, YouTube, Amazon, Print, Wallpaper and more |
| **6 Category Modes** | Clothing, Jewelry, Furniture, Portrait, Product, General |

---

## 🚀 Quick Start (macOS — No VS Code Needed)

### Option A — Double-Click Installer (Easiest)

1. Download or clone this repo
2. Open Terminal in the folder
3. Run:
```bash
chmod +x install.sh && ./install.sh
```
4. Double-click **`Launch_Siar_Resizer.command`** to open the app

---

### Option B — Manual (if you already have Python)

```bash
# 1. Install required packages
pip3 install customtkinter Pillow

# 2. Install optional AI packages (recommended)
pip3 install opencv-python openpyxl

# 3. Run
python3 image_resizer.py
```

---

### Option C — Standalone .app (share with anyone, no Python needed)

```bash
# After running install.sh:
chmod +x build_mac_app.sh && ./build_mac_app.sh
# Find your app at:  dist/SiarDigital_ImageResizer.app
```

---

## 🤖 AI Libraries

The app works with **zero** AI libraries — features degrade gracefully. Install any of these to unlock more power:

| Library | Feature | Install |
|---|---|---|
| **OpenCV** | Face detection, GrabCut body segmentation | `pip install opencv-python` |
| **YOLOv8** | Deep object detection (most accurate) | `pip install ultralytics` |
| **rembg** | AI watermark / background removal | `pip install rembg` |
| **MediaPipe** | Pose segmentation | `pip install mediapipe` |
| **openpyxl** | Excel audit reports | `pip install openpyxl` |

The install script offers to install all of these automatically.

---

## 🖥️ macOS Compatibility

Tested on:
- macOS Ventura 13.x
- macOS Sonoma 14.x
- macOS Sequoia 15.x (Apple Silicon + Intel)

**Requirements:**
- Python 3.9 or later (from [python.org](https://www.python.org/downloads/) or Homebrew)
- No Xcode needed
- No VS Code needed

> **Homebrew Python:** `brew install python`
> **Tk fix for macOS:** `brew install python-tk`

---

## 📁 File Structure

```
SiarDigital_ImageResizer/
├── image_resizer.py          ← Main application
├── requirements.txt          ← All dependencies
├── install.sh                ← One-click macOS installer
├── run.sh                    ← Terminal launcher
├── build_mac_app.sh          ← Build standalone .app
└── README.md                 ← This file
```

**Output structure (auto-created):**
```
MyPhotos/                     ← Your input folder
MyPhotos_resized/             ← Auto-created output
├── image1.webp
├── subfolder/
│   └── image2.webp
└── Resize_Audit_Report.xlsx  ← Per-file stats
```

---

## 🔧 Placement Modes

| Mode | Best For |
|---|---|
| Smart Crop (AI) | Fashion, portraits, product shots |
| Mirror BG (Smart Fill) | Any image — no black bars |
| AI Background Extend | Landscape to portrait conversion |
| Fill & Crop (Center) | Square crops, social media |
| Letterbox (Dark BG) | Cinematic presentation |
| Letterbox (White BG) | E-commerce white backgrounds |
| Stretch to Fit | When exact dimensions are required |

---

## 📝 Supported Formats

**Input:** JPG, JPEG, PNG, WEBP, TIFF, BMP, GIF, ICO, PPM

**Output:** WEBP, JPEG, PNG, TIFF, BMP

---

## 🐞 Troubleshooting

**App doesn't open / crashes immediately:**
```bash
python3 image_resizer.py
# Check the Terminal output for the exact error
```

**"No module named tkinter" on macOS:**
```bash
brew install python-tk
# or download Python from python.org (includes Tk)
```

**OpenCV error on Apple Silicon:**
```bash
pip install opencv-python-headless
```

**"Permission denied" on install.sh:**
```bash
chmod +x install.sh run.sh build_mac_app.sh
```

**Logs location:** `~/SiarDigital_ImageResizer_Logs/`

---

## 📄 License

Created by **Asif Nawaz** | Siar Digital 2026 | All Rights Reserved  
Website: [www.siardigital.com](http://www.siardigital.com)
