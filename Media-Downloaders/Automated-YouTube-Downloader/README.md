Currently it downloads in 480p and the subtitles. Can be easily changed and I use it for archiving my favorite channels.
---

# Automated YouTube Channel Downloader

A robust Bash script designed to archive YouTube channels efficiently. This tool automatically downloads videos, subtitles, and metadata while managing storage space and network usage.

## 📋 Features

* **Archive Tracking:** Uses a `.txt` archive file to track downloaded videos, preventing duplicates if run multiple times.
* **Storage Efficient:** configured to download `bv[height<=480]+ba` (Video at 480p max + Best Audio), striking a balance between quality and storage space.
* **Smart Filtering:** Automatically excludes YouTube "Shorts" (`!is_short`).
* **Subtitle Support:** Downloads, writes, and embeds English subtitles/closed captions.
* **Network Polite:** Limits download rate to 1M/s to prevent network congestion.
* **Organization:** Saves files into folders named after the Channel, formatted as `Date - Title`.

## 🛠️ Prerequisites

To run this script, you must have the following installed on your system (Ubuntu/Linux/macOS):

1. **yt-dlp**: The core download engine.
```bash
sudo curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /usr/local/bin/yt-dlp
sudo chmod a+rx /usr/local/bin/yt-dlp

```


2. **FFmpeg**: Required to merge video and audio streams.
```bash
sudo apt install ffmpeg

```


3. **Node.js**: Required for the script's JavaScript runtime flag (`--js-runtimes node:/usr/bin/nodejs`).
```bash
sudo apt install nodejs

```



## 🚀 Installation & Usage

1. **Download the script**
Save the `Florian_Schmid_Automated_Youtube_Channel_Downloader.sh` file to your desired directory.
2. **Make it executable**
Open your terminal and run:
```bash
chmod +x Florian_Schmid_Automated_Youtube_Channel_Downloader.sh

```


3. **Configure Channels**
Open the script in any text editor (nano, vim, VS Code) and look for the `CHANNELS_TO_DOWNLOAD` array at the top. Add the URLs of the channels you wish to archive:
```bash
CHANNELS_TO_DOWNLOAD=(
  "https://www.youtube.com/@FlorianSchmid-Swede/videos"
  "https://www.youtube.com/@AnotherChannel/videos"
)

```


4. **Run the script**
```bash
./Florian_Schmid_Automated_Youtube_Channel_Downloader.sh

```



## ⚙️ Configuration Details

The script comes pre-configured with the following `yt-dlp` arguments. You can modify these inside the script if needed:

* **Resolution:** `-f 'bv[height<=480]+ba'` (Change `480` to `720` or `1080` for higher quality).
* **Rate Limit:** `--limit-rate 1M` (Remove or change this line to uncap download speeds).
* **Shorts:** `--match-filter "!is_short"` (Remove this line if you *do* want to download Shorts).

## 📝 Author

**Florian Schmid**

* Created: December 21, 2025

## ⚖️ License

This project is open for personal use and modification.
