#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [ -x ".venv/bin/python" ]; then
    PY=".venv/bin/python"
else
    PY="python3"
fi

echo "Building NotchType for macOS..."
"$PY" -m PyInstaller --noconfirm --clean --windowed --onedir --name NotchType --osx-bundle-identifier com.shawonpaul.notchtype --hidden-import=pynput.keyboard._darwin --hidden-import=pynput.mouse._darwin main.py

echo ""
echo "Build complete: dist/NotchType.app"
