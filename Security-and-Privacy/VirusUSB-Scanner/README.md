# USB Malware Scanner (ClamAV Wrapper)

A practical Bash utility designed for Linux users to automate the process of scanning external USB drives for threats. This script eliminates the need to manually locate mount points by auto-detecting connected media and leveraging the **ClamAV** engine for a deep scan.

## ✨ Features

* **Auto-Detection**: Automatically identifies the mount point for USB drives located in `/run/media/$USER`.
* **Definition Updates**: Automatically runs `freshclam` to ensure your virus database is current before starting.
* **Targeted Output**: Uses the `-i` flag to hide clean files, showing only infected results for a cleaner terminal experience.
* **Audible Alerts**: Beeps upon threat detection to grab your attention.
* **Simple Logic**: Provides a clear success/fail summary based on the scan results.

## 🚀 Prerequisites

You must have **ClamAV** installed on your system. 

```bash
# Ubuntu/Debian/Mint
sudo apt update && sudo apt install clamav clamav-daemon

# Fedora
sudo dnf install clamav clamav-update

# Arch Linux
sudo pacman -S clamav
