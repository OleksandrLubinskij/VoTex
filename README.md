# VoTex

Desktop application for transcribing audio and video content using OpenAI Whisper. Built as a university coursework project.

## Requirements

* **Python 3.11.x**
* **FFmpeg** (required for audio/video processing)

## Getting Started

### Windows

1. **First-time setup:**
   Run the setup script from the project root:

   ```cmd
   .\setup.bat
   ```

2. **Run the application:**
   Activate the virtual environment and start VoTex:

   ```cmd
   venv\Scripts\activate
   python main.py
   ```

   *(For subsequent launches, you can just activate `venv` and run `python main.py`.)*

### Linux

1. **First-time setup:**
   Make the setup script executable and run it from the project root:

   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```

2. **Run the application:**
   Activate the virtual environment and start VoTex:

   ```bash
   source venv/bin/activate
   python main.py
   ```

## Troubleshooting

### Windows

#### Error: "FFmpeg was not found!"

1. Open Command Prompt (`cmd`) as **Administrator**.
2. Install FFmpeg using Chocolatey:

   ```cmd
   choco install ffmpeg
   ```

3. Re-run `.\setup.bat`.

#### Error: "Python 3.11 not found!"

If Python is not recognized, make sure Python 3.11 (64-bit) is installed and added to your system environment variables:

1. Press `Win + R`, type `sysdm.cpl`, and press **Enter**.
2. Go to the **Advanced** tab and click **Environment Variables...**.
3. Under **System variables**, select `Path` and click **Edit...**:
   * Add the path to your **Python installation folder**.
   * Add the path to the **Scripts** folder inside your Python directory.
4. Click **OK** to save your changes.
5. If a `venv` folder was partially created during the failed setup, delete it.
6. Run `.\setup.bat` again, then start the app.

### Linux

#### Error: "FFmpeg was not found!"

Install FFmpeg using your distribution's package manager:
* **Fedora:**
  ```bash
  sudo dnf install ffmpeg
  ```

#### Error: "Python 3.11 not found!"

Install Python 3.11 and its virtual environment module:
* **Fedora:**
  ```bash
  sudo dnf install python3.11
  ```

If a `venv` folder was partially created during the failed setup, remove it (`rm -rf venv`) and run `./setup.sh` again.
