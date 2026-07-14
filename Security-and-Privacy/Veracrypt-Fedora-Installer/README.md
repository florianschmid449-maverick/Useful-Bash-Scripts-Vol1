# VeraCrypt Fedora Auto-Installer

A lightweight, automated Bash script to securely download and install the official VeraCrypt RPM on Fedora Linux. 

Because VeraCrypt is specialized security software, it isn't included in the standard Fedora repositories. This script streamlines the process by fetching the official release, resolving required dependencies (like `fuse` and `pcsc-lite`), and cleaning up temporary files—all in a single command.

## Features
* **Automated Download:** Fetches the latest official VeraCrypt `.rpm` release directly from the source.
* **Dependency Resolution:** Leverages `dnf` to automatically install any missing system dependencies.
* **Privilege Checking:** Ensures the script is run with the necessary `sudo` permissions before executing.
* **Clean Exit:** Automatically removes the downloaded installation files once the setup is complete.

## Prerequisites
* Fedora Linux (Tested on Fedora Workstation)
* Root (`sudo`) privileges
* An active internet connection

## Installation & Usage

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/kidnotorious/veracrypt-fedora-installer.git](https://github.com/kidnotorious/veracrypt-fedora-installer.git)
   cd veracrypt-fedora-installer
