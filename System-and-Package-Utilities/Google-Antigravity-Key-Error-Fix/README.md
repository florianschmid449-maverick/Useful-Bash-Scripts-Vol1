I wrote this script cause I reinstall ubuntu mate a lot and I get a gpg key error, this script fixes that.
---

# Antigravity Installer & Fixer

This repository contains a Bash script designed to automate the installation of the **Google Antigravity** package on Ubuntu systems. It also includes a specific fix for a common `sources.list` configuration typo ("questing").

## 📋 Features

* **Auto-Fixes Sources:** Detects and replaces the incorrect "questing" codename in `/etc/apt/sources.list` with your actual system codename (e.g., `noble`, `jammy`) using `lsb_release`.
* **Repository Setup:** Automatically adds the Google Antigravity GPG key and repository to your system sources.
* **Automated Install:** Updates package lists and installs the `antigravity` package in one go.

## 🚀 Usage

1. **Download the script** (or clone this repo):
```bash
wget https://github.com/yourusername/repo-name/raw/main/antigravity.sh

```


2. **Make the script executable:**
```bash
chmod +x antigravity.sh

```


3. **Run the script:**
```bash
./antigravity.sh

```


*Note: The script requires `sudo` privileges to modify system files and install packages. You will be prompted for your password.*

## 🛠️ What the Script Does

1. **Backup & Fix:** Backs up your `/etc/apt/sources.list` to `sources.list.bak` and runs a `sed` command to fix the specific "questing" typo.
2. **Key Management:** Downloads the Google repo signing key to `/etc/apt/keyrings/antigravity-repo-key.gpg`.
3. **Repo Addition:** Adds the `antigravity-auto-updater-dev` repository to `/etc/apt/sources.list.d/`.
4. **Install:** Runs `apt update` and `apt install -y antigravity`.

## ⚠️ Requirements

* **OS:** Ubuntu or Debian-based Linux distribution.
* **Dependencies:** `curl`, `gpg`, `lsb-release`.
* **Permissions:** Root/Sudo access.
