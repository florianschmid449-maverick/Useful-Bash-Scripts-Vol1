# 🛠️ Useful Bash Scripts (Vol 1)

[![Bash Shell](https://img.shields.io/badge/shell-bash-4eae47.svg?style=flat-out-line&logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Linux Support](https://img.shields.io/badge/platform-linux-lightgrey.svg?style=flat-out-line&logo=linux)](https://en.wikipedia.org/wiki/Linux)
[![Fedora Optimized](https://img.shields.io/badge/distro-fedora-blue.svg?style=flat-out-line&logo=fedora&logoColor=white)](https://getfedora.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A curated collection of highly utility-driven **useful bash scripts**, system automation tools, security scanning utilities, media downloaders, and environment bootstraps, optimized primarily for **Fedora Linux** systems, with support for other major Linux distributions like Debian/Ubuntu.

This repository consolidates 23 previously standalone developer scripts into a single organized structure, designed for power users, developers, and system administrators looking to automate daily tasks, configure new installations, secure external drives, and download/backup data seamlessly.

---

## 🔍 SEO & Keywords
*Useful Bash Scripts*, *Fedora Linux Automation*, *Shell Script Backups*, *VPN Mullvad Installer*, *Linux Forensics ClamAV*, *Audio Video Downloader Bash*, *Linux system setups*, *shell script collections*, *automated linux bootstrapping*, *offline python learning fedora*, *VSCodium offline installer*.

---

## 📁 Repository Structure & Categories

The repository is divided into 7 distinct functional categories to keep navigation clean and modular.

```
Useful-Bash-Scripts-Vol1/
├── Backup-and-Recovery/                 # System, app, and device backups
├── File-and-Desktop-Automation/        # File organization & cron automation
├── Media-Downloaders/                  # High-quality audio/video downloading tools
├── Security-and-Privacy/                # VPN setup, malware scanning & forensics
├── System-Setup-and-Bootstraps/        # Fresh-install developer environments
├── System-and-Package-Utilities/        # Custom package manager/repo helpers
└── Web-and-Text-Utilities/             # Offline scrapers and text mirrors
```

---

## 🚀 Quick Catalog & Quick Links

| Category | Script Name | Script File | Target Platform | Description |
| :--- | :--- | :--- | :--- | :--- |
| **Backup & Recovery** | [Fedora-App-Backup](./Backup-and-Recovery/Fedora-App-Backup/) | `generatebackup.sh` | Fedora Linux | Creates backup lists of installed packages and system configs. |
| **Backup & Recovery** | [Thunderbird-Backup](./Backup-and-Recovery/Thunderbird-Backup/) | `ThunderbirdBackup.sh` | Linux (Generic) | Safely backs up all Thunderbird user profiles and emails. |
| **Backup & Recovery** | [Samsung-Backup-No-Root](./Backup-and-Recovery/Samsung-Backup-No-Root/) | `Samsung_Backup.sh` | Android (via ADB) | Performs a maximum local backup of Samsung devices over ADB. |
| **System Setup & Bootstraps** | [Fedora-Python-Starter](./System-Setup-and-Bootstraps/Fedora-Python-Starter/) | `cpython.sh` | Fedora Linux | Installs offline Python libraries and beginner IDEs (Thonny/IDLE). |
| **System Setup & Bootstraps** | [VSCode-Offline-Fedora](./System-Setup-and-Bootstraps/VSCode-Offline-Fedora/) | `vscodeoffline.sh` | Fedora Linux | Configures local/offline installations of VS Code. |
| **System Setup & Bootstraps** | [Zero-to-JavaScript-Fedora](./System-Setup-and-Bootstraps/Zero-to-JavaScript-Fedora/) | `Zero-to-JavaScript.sh` | Fedora Linux | Configures a JS setup with Node v20 LTS, VSCodium, Zeal, & practice folders. |
| **System & Package Utilities** | [DNF-Patience](./System-and-Package-Utilities/DNF-Patience/) | `dnftolerate.sh` | Fedora Linux | Modifies DNF configs to optimize mirrors and add parallel downloads. |
| **System & Package Utilities** | [Google-Antigravity-Key-Error-Fix](./System-and-Package-Utilities/Google-Antigravity-Key-Error-Fix/) | `antigravity.sh` | Ubuntu Linux | Resolves GPG key errors and typos in Google Antigravity software source lists. |
| **System & Package Utilities** | [ResoluteDNS](./System-and-Package-Utilities/ResoluteDNS/) | `turbodnsfedora.sh` | Fedora Linux | Configures DNS resolution for high-speed, reliable Fedora web surfing. |
| **Security & Privacy** | [Mullvad-Fedora-Installer](./Security-and-Privacy/Mullvad-Fedora-Installer/) | `MullvadBrowserInstallVPN.sh` | Fedora Linux | Automates repo addition, key verification, and install of Mullvad VPN & Browser. |
| **Security & Privacy** | [Mullvad-Debian-Installer](./Security-and-Privacy/Mullvad-Debian-Installer/) | `Mullvad_vpn_Mullvad_Browser_Install.sh` | Debian/Ubuntu | Installs Mullvad suite on Debian/Ubuntu systems with proper keyring management. |
| **Security & Privacy** | [Veracrypt-Fedora-Installer](./Security-and-Privacy/Veracrypt-Fedora-Installer/) | `veracryptFedoraInstall.sh` | Fedora Linux | Fetches, compiles, or installs VeraCrypt for secure on-the-fly encryption. |
| **Security & Privacy** | [VirusUSB-Scanner](./Security-and-Privacy/VirusUSB-Scanner/) | `virususb.sh` | Linux (Generic) | Scans auto-mounted USB flash drives automatically via ClamAV. |
| **Security & Privacy** | [SchmidVScan-Forensics](./Security-and-Privacy/SchmidVScan-Forensics/) | `schmidvscan.sh` | Fedora / RedHat | Performs deep static forensic checks (Exif, Binwalk, URL extraction) & ClamAV. |
| **Media Downloaders** | [Automated-YouTube-Downloader](./Media-Downloaders/Automated-YouTube-Downloader/) | `Florian_Schmid_Automated_Youtube_Channel_Downloader.sh` | Linux (Generic) | Downloads entire YouTube channels or playlists with auto-archiving. |
| **Media Downloaders** | [Fedora-HQ-Video-Downloader](./Media-Downloaders/Fedora-HQ-Video-Downloader/) | `video.sh` | Fedora Linux | High-quality YouTube video downloader script using yt-dlp. |
| **Media Downloaders** | [Sonic-DL-Audio](./Media-Downloaders/Sonic-DL-Audio/) | `audio.sh` | Linux (Generic) | Extracts maximum-quality audio (MP3/FLAC) from video URLs. |
| **Media Downloaders** | [Install-Zotify-Fedora](./Media-Downloaders/Install-Zotify-Fedora/) | `install_zotify_fedora.sh` | Fedora Linux | Installs Zotify with proper FFmpeg/Pipx configuration. |
| **File & Desktop Automation** | [Cron-Move-Downloads-to-Pictures](./File-and-Desktop-Automation/Cron-Move-Downloads-to-Pictures/) | `boogeraids.sh` | Linux (Generic) | Installs a cron job to automatically move pictures from Downloads to Pictures. |
| **File & Desktop Automation** | [Manual-Move-Downloads-to-Pictures](./File-and-Desktop-Automation/Manual-Move-Downloads-to-Pictures/) | `Florian Schmid Move Photos from Downloads to Pictures.sh` | Linux (Generic) | Manually cleans the Downloads folder, moving images to the Pictures folder. |
| **Web & Text Utilities** | [Website-Text-Mirror](./Web-and-Text-Utilities/Website-Text-Mirror/) | `mirror_text.sh` | Linux (Generic) | Scrapes and text-mirrors web pages for offline reference/clean reading. |
| **Web & Text Utilities** | [Stealth-Text-Mirror](./Web-and-Text-Utilities/Stealth-Text-Mirror/) | `Interactive_mirror_text.sh` | Linux (Generic) | Interactive command-line terminal browser for clean text reading. |
| **Web & Text Utilities** | [Google-Apps-Script-Delete-Empty-Folders](./Web-and-Text-Utilities/Google-Apps-Script-Delete-Empty-Folders/) | `googleappsscriptsdeleteemptyfolders.txt` | Google Drive | Deletes all empty nested folders recursively from a user's Google Drive. |

---

## 🛠️ Detailed Category Breakdowns

### 1. Backup & Recovery
Keep your applications, desktop profiles, and mobile devices backed up.
*   **Fedora-App-Backup:** Solves the hassle of manually backing up packages on a Fedora upgrade. It saves a list of active RPMs, Flatpaks, repository files, and critical user preferences.
*   **Thunderbird-Backup:** Safeguards user email databases, credentials, configurations, and address books from Thunderbird profiles by packaging them into compressed archives.
*   **Samsung-Backup-No-Root:** Leveraging Android Debug Bridge (ADB), this script downloads and compresses data folders, device backups, and system files without requiring phone root access.

### 2. System Setup & Bootstraps
Accelerate setting up developer workspaces on a fresh installation.
*   **Fedora-Python-Starter:** Prepares a student or developer to write python offline. It updates the system, installs IDLE/Thonny IDEs, and pre-caches key libraries like `numpy`, `pygame`, `pandas`, `requests`, and `matplotlib`.
*   **VSCode-Offline-Fedora:** A tool to configure and boot Microsoft VS Code on machines with restricted internet access.
*   **Zero-to-JavaScript-Fedora:** Creates a dedicated workspace (`~/Documents/JS_Practice`), downloads Node.js v20.11.1 LTS binaries directly to `/usr/local/bin`, installs VSCodium (the telemetry-free build of VS Code), and installs Zeal for browsing developer documentation completely offline.

### 3. System & Package Utilities
Make your operating system faster and resolve repository errors.
*   **DNF-Patience:** Configures the DNF package manager on Fedora to enable `max_parallel_downloads=10` and `fastestmirror=True`, drastically reducing the wait time for system updates.
*   **Google-Antigravity-Key-Error-Fix:** Resolves apt GPG signature validation issues and corrects the "questing" distro release typo in Google's auto-updater repositories on Ubuntu systems.
*   **ResoluteDNS:** Sets fast, reliable DNS server overrides (e.g. Cloudflare or Google Public DNS) system-wide on Fedora for lower latency web queries.

### 4. Security & Privacy
Keep your connection private, and analyze files for malicious code.
*   **Mullvad Installers (Fedora & Debian):** Add repositories, download GPG keys, and install the Mullvad VPN daemon alongside the secure Mullvad Web Browser with zero manual steps.
*   **Veracrypt-Fedora-Installer:** Pulls and configures VeraCrypt, allowing users to mount and manage encrypted storage containers.
*   **VirusUSB-Scanner:** A targeted tool that scans USB flash drives mounted in `/run/media/$USER` using ClamAV, and alerts the user with a terminal ring bell if any threat is identified.
*   **SchmidVScan-Forensics:** A heavy-duty offline forensic analyzer. It generates SHA-256 signatures, runs ExifTool for metadata, invokes Binwalk to detect hidden polyglot structures, extracts executable strings, and scans the target through ClamAV.

### 5. Media Downloaders
Download videos, music, and archives locally to bypass network limitations.
*   **Automated-YouTube-Downloader:** Recursively downloads entire YouTube channels or customized playlists, renaming them clean and tracking downloaded archive logs to avoid duplicate pulls.
*   **Fedora-HQ-Video-Downloader:** A quick command wrapper around `yt-dlp` to download any online stream in high resolution (1080p, 4K, 8K) with audio merged.
*   **Sonic-DL-Audio:** Extracts raw audio tracks from videos and saves them as compressed, high-fidelity `.mp3` or `.flac` files.
*   **Install-Zotify-Fedora:** Installs Zotify (the spotify downloader) inside an isolated `pipx` container, resolving FFmpeg and codec requirements automatically.

### 6. File & Desktop Automation
Say goodbye to messy default desktop folders.
*   **Cron-Move-Downloads-to-Pictures:** A background automation script. Running it once adds a daily cron task (scheduled for 7:00 PM) that moves downloaded images to your Pictures directory without overwriting identically named files.
*   **Manual-Move-Downloads-to-Pictures:** A terminal-interactive version of the download organizer, providing detailed console output on every file processed.

### 7. Web & Text Utilities
Save pages to readable text documents or command line interfaces.
*   **Website-Text-Mirror:** Extracts reading text from any online web article, eliminating ads, sidebars, cookie menus, and complex javascript structures.
*   **Stealth-Text-Mirror:** An interactive shell browser wrapper designed for reading text-only mirrored sites quickly and discreetly inside a terminal.
*   **Google-Apps-Script-Delete-Empty-Folders:** A raw JavaScript snippet that scans and cleans out empty directories in Google Drive, freeing up space and organization structures.

---

## 💻 General Usage Guide

To use any script in this repository, follow these general steps:

1.  **Clone the Repository:**
    ```bash
    git clone https://github.com/your-username/Useful-Bash-Scripts-Vol1.git
    cd Useful-Bash-Scripts-Vol1
    ```

2.  **Navigate to the Tool Directory:**
    ```bash
    cd Category-Name/Tool-Folder-Name
    ```

3.  **Make the Script Executable:**
    ```bash
    chmod +x script_name.sh
    ```

4.  **Run the Script:**
    ```bash
    ./script_name.sh
    ```
    *Note: Some system configuration scripts (like installers and repository setup tools) require root access and should be run with `sudo ./script_name.sh`.*

---

## 📄 License
This repository is licensed under the **MIT License**. See each directory for individual licensing specifics or read the main license info where applicable.
