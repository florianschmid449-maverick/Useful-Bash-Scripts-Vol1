# Sonic-DL 🎵

**Sonic-DL** is a specialized, fire-and-forget bash utility designed for **Fedora Linux**. It automates the extraction of the highest possible quality audio from video URLs and playlists. 

It handles its own installation, dependency management (`yt-dlp` & `ffmpeg`), and updates automatically every time you run it.

## 🚀 Features

* **Zero-Config Installation:** The script detects if it's running from `/usr/local/bin`. If not, it self-installs and prompts you to delete the source file.
* **Fedora Optimized:** Built specifically for `dnf` package management.
* **Auto-Healing:** Checks for and installs `yt-dlp` and `ffmpeg` if missing.
* **Always Up-to-Date:** Runs a quiet update for `yt-dlp` before every download to bypass extractor throttles.
* **Highest Quality:** Forces VBR 0 (Best Quality) MP3 conversion.
* **Organized:** Saves all files automatically to `~/Music/downloaded`.

## 📦 Installation

You don't need to manually move files. Just download the script and run it once.

1.  Download the script (or clone this repo):
    ```bash
    git clone [https://github.com/YOUR_USERNAME/Sonic-DL.git](https://github.com/YOUR_USERNAME/Sonic-DL.git)
    cd Sonic-DL
    ```

2.  Make it executable and run it:
    ```bash
    chmod +x audio.sh
    ./audio.sh
    ```

3.  The script will ask for `sudo` permission to copy itself to `/usr/local/bin/audio`. Once confirmed, it will say:
    > `[✓] Installed successfully!`

4.  You can now delete the original folder/file.

## 🎧 Usage

Since the script installs itself as a system command, you can run it from any directory in your terminal.

**Interactive Mode:**
```bash
audio
# You will be prompted to paste a URL
