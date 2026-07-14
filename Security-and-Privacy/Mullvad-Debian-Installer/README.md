# Mullvad VPN & Browser Installer

![Bash](https://img.shields.io/badge/Language-Bash-4EAA25?style=flat-square)
![OS](https://img.shields.io/badge/OS-Linux%20%28Debian%2FUbuntu%29-FCC624?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-blue?style=flat-square)

A lightweight Bash script that automates the official installation process for both **Mullvad VPN** and the **Mullvad Browser** on Debian-based Linux distributions (Ubuntu, Linux Mint, Kali, Pop!_OS, etc.).

## 🚀 Features

* **Dependency Check:** Automatically checks for and installs `curl` if missing.
* **Security:** Downloads and installs the official Mullvad GPG signing key.
* **Repository Setup:** Adds the stable Mullvad repository to your `sources.list.d`.
* **Dual Installation:** Installs both the VPN client and the Privacy Browser in one go.
* **Architecture Aware:** Uses `dpkg --print-architecture` to ensure the correct repository version is added.

## 📋 Prerequisites

* A Debian-based Linux distribution (Ubuntu, Mint, etc.).
* `sudo` privileges.
* Internet connection.

## 🛠️ Usage

1.  **Download the script** (or clone this repository):
    ```bash
    git clone [https://github.com/YOUR_USERNAME/mullvad-vpn-browser-installer.git](https://github.com/YOUR_USERNAME/mullvad-vpn-browser-installer.git)
    cd mullvad-vpn-browser-installer
    ```

2.  **Make the script executable:**
    ```bash
    chmod +x Mullvad_vpn_Mullvad_Browser_Install.sh
    ```

3.  **Run the script:**
    ```bash
    ./Mullvad_vpn_Mullvad_Browser_Install.sh
    ```

4.  **Follow the prompts:** You will be asked to enter your password for `sudo` permissions to install the packages.

## 🔍 How It Works

The script performs the following steps based on the official Mullvad documentation:

1.  **Checks for Curl:** Verifies if `curl` is installed to handle the key download.
2.  **Keyring Installation:** Downloads `mullvad-keyring.asc` to `/usr/share/keyrings/`.
3.  **Repo Configuration:** Adds the official repo URL to `/etc/apt/sources.list.d/mullvad.list`.
4.  **Install:** Updates the `apt` cache and runs `apt install mullvad-vpn mullvad-browser`.

## ⚠️ Disclaimer

This is an unofficial installer script designed for convenience. I am not affiliated with Mullvad VPN AB. Always review scripts before running them on your system.
