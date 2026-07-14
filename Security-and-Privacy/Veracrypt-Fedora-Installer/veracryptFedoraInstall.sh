#!/usr/bin/env bash

# Exit immediately if a command fails
set -e 

# Define the VeraCrypt version and GitHub release URL
VC_VERSION="1.26.24"
RPM_URL="https://github.com/veracrypt/VeraCrypt/releases/download/VeraCrypt_${VC_VERSION}/veracrypt-${VC_VERSION}-Fedora-40-x86_64.rpm"
TEMP_RPM="/tmp/veracrypt.rpm"

echo "========================================"
echo "  VeraCrypt Installer for Fedora Linux  "
echo "========================================"

# 1. Check for root privileges
if [[ $EUID -ne 0 ]]; then
   echo "Error: This script must be run as root."
   echo "Please run it again using 'sudo'." 
   exit 1
fi

# 2. Ensure 'wget' is installed for downloading
echo "[1/4] Ensuring 'wget' is installed..."
dnf install -y wget

# 3. Download the official VeraCrypt RPM
echo "[2/4] Downloading VeraCrypt v${VC_VERSION}..."
wget -q --show-progress -O "$TEMP_RPM" "$RPM_URL"

# 4. Install the downloaded RPM 
# (DNF automatically handles dependencies like fuse and pcsc-lite)
echo "[3/4] Installing VeraCrypt and resolving dependencies..."
dnf install -y "$TEMP_RPM"

# 5. Clean up the downloaded file
echo "[4/4] Cleaning up temporary files..."
rm -f "$TEMP_RPM"

echo "========================================"
echo "Success! VeraCrypt has been installed."
echo "========================================"
