Short story: So I needed a script to pull as much data from a phone with spyware on it, as fast as possible. The spyware on it is the type that private investigators and security companies use to track people illegally, so I needed to dump as much as possible before the person on the other end got wise. I got a surpising amount of stuff off of it. Last time I had a phone that had spyware on it from this secuirty firm, I wasn't able to get anything off before the person controlling it shut it down

---

# Samsung Maximum Backup (No Root)

A Bash script designed to extract as much data as possible from an **unrooted** Samsung (or general Android) device. This tool automates the `adb` backup process, pulling files, APKs, and system information into a timestamped directory.

## 🚀 Features

* **Full ADB Backup:** Initiates a standard `adb backup -all` (includes APKs, OBBs, and shared storage).
* **Media & File Pull:** Manually pulls key directories (`DCIM`, `Download`, `Documents`, `WhatsApp`, `Signal`, etc.) to ensure accessible copies of your files.
* **APK Extraction:** Extracts the `.apk` installation files for *all* installed packages.
* **Metadata Extraction:** Dumps system info (`dumpsys`, `getprop`), partition info, and attempts to query SMS/Call logs.
* **Integrity Check:** Automatically generates `SHA256SUMS.txt` for all backed-up files.

## 📋 Prerequisites

1. **ADB Installed:** You need `android-tools` or the Android SDK Platform-Tools installed.
* **Ubuntu/Debian:** `sudo apt install adb`
* **macOS:** `brew install android-platform-tools`


2. **USB Debugging Enabled:**
* Go to **Settings > About Phone > Software Information**.
* Tap **Build Number** 7 times to enable Developer Options.
* Go to **Settings > Developer Options** and enable **USB Debugging**.


3. **USB Cable:** Connect your phone to your computer.

## 🛠️ Usage

1. **Clone or Download** this repository.
2. **Make the script executable:**
```bash
chmod +x Samsung_Backup.sh

```


3. **Run the script:**
```bash
./Samsung_Backup.sh

```


4. **Follow On-Screen Prompts:**
* **Unlock your phone.**
* Authorize the computer ("Allow USB debugging?").
* When the "Full Backup" starts, look at your phone screen and tap **"Back up my data"** (you may need to enter your lock screen password).



## 📂 Output Structure

The script creates a directory named `samsung_backup_YYYYMMDD_HHMMSS` in your `$HOME` folder.

```text
~/samsung_backup_20251221_173000/
├── adb/
│   └── full.ab            # The encrypted Android backup file (restore using `adb restore`)
├── apks/
│   ├── com.android.chrome.apk
│   └── ...                # Individual installers for all your apps
├── files/
│   ├── DCIM/              # Photos and Videos
│   ├── Download/
│   ├── WhatsApp/
│   └── ...
├── meta/
│   ├── device.txt         # Serial number, Android version, Model
│   ├── packages.txt       # List of installed package names
│   ├── storage.txt        # Disk usage info
│   ├── sms.txt            # SMS database dump (if accessible)
│   └── calls.txt          # Call log dump (if accessible)
└── SHA256SUMS.txt         # Checksums for verification

```

## ⚠️ Limitations & Notes

* **No Root Access:** Because this script runs without root privileges, it cannot access internal app data databases (e.g., Signal message history or banking app secure storage) unless the app explicitly allows ADB backups.
* **SMS/Call Logs:** The script attempts to query `content://sms` and `content://call_log`. On newer Android versions (Android 12+), this may return empty files due to security restrictions.
* **Restoring:** To restore the `full.ab` file, use the command:
```bash
adb restore path/to/full.ab

```



## 📝 About

* **Author:** Florian Schmid
* **Created:** December 21, 2025
* **Language:** Bash

## ⚖️ Disclaimer

This script is provided "as is" without warranty of any kind. Always verify your backups before wiping a device.
