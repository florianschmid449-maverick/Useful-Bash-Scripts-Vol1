# Mullvad Suite Installer for Fedora

This repository contains a shell script to automate the installation of the **Mullvad VPN** client and the **Mullvad Browser** on Fedora Linux. It handles repository configuration, GPG key importation, and package installation in one go.

---

## 🚀 Features

* **Automated Repo Setup**: Adds the official Mullvad RPM repository using `dnf config-manager`.
* **Security First**: Imports the official Mullvad GPG keyring to verify package authenticity.
* **Dependency Management**: Ensures `dnf-plugins-core` is present before attempting configuration.
* **Streamlined Installation**: Installs both the VPN and the privacy-focused browser simultaneously.

---

## 🛠️ Prerequisites

* **OS**: Fedora Linux (Workstation, Silverblue, or Server).
* **Privileges**: `sudo` access is required to modify system repositories and install software.

---

## 📖 How to Use

### 1. Download the script
You can clone this repository or simply download the script file directly:
```bash
git clone [https://github.com/yourusername/mullvad-fedora-installer.git](https://github.com/yourusername/mullvad-fedora-installer.git)
cd mullvad-fedora-installer
