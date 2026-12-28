#!/usr/bin/env bash
set -e

echo "[1/3] Creating virtual environment using Python 3.11..."

if ! command -v python3.11 >/dev/null 2>&1; then
    echo ""
    echo "ERROR: Python 3.11 not found!"
    echo "Please make sure Python 3.11 is installed (e.g., python3.11 and python3.11-venv)."
    exit 1
fi

python3.11 -m venv venv

echo "[2/3] Updating pip and installing dependencies..."
source venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt

echo "[3/3] Checking for FFmpeg..."
if ! command -v ffmpeg >/dev/null 2>&1; then
    echo "WARNING: FFmpeg was not found!"
else
    echo "FFmpeg is installed and ready."
fi

echo ""
echo "Setup is complete with Python 3.11!"
