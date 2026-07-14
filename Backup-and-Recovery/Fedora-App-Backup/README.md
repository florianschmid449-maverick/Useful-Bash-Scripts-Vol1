# Fedora App Backup & Restore Generator 🎩✨

A lightweight, no-nonsense Bash script designed to make distro-hopping or wiping your Fedora system completely painless. 

Instead of dumping every single package on your system (which leads to dependency nightmares and bloat), this script specifically targets **explicitly user-installed DNF packages** and **Flatpak applications**. It then generates a ready-to-use `restore_fedora_apps.sh` script that you can run on a fresh install to get your system back up to speed in minutes.

## Features
* **Smart DNF Querying:** Ignores base system libraries and dependencies to prevent conflicts on your new install.
* **Flatpak Support:** Automatically detects installed Flatpak applications and adds them to the restore script.
* **RPM Fusion Ready:** Includes a commented-out section in the generated script to easily re-enable RPM Fusion for media codecs and drivers.

---

## 🚀 How to Back Up Your Apps

1. **Clone or download** this repository to your Fedora machine.
2. **Make the generator script executable:**
   ```bash
   chmod +x generate_backup.sh
