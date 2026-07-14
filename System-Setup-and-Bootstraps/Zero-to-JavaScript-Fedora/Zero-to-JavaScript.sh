#!/bin/bash
# Description: Automated environment setup script for JavaScript development on Fedora.
# Author: Florian Schmid
# Installs: Node.js (v20.11.1 LTS), VSCodium, Zeal, NPM, and creates workspace folder.

# Exit immediately if any command fails
set -e

echo "============================================="
echo "  Fedora JavaScript Bootstrap (Zero-to-JS)"
echo "============================================="
echo "This script will set up your JavaScript learning environment."
echo "It requires root permissions to install packages and binaries."
echo ""

# 1. Privilege & OS Check
if [ "$EUID" -ne 0 ]; then
    echo "❌ Error: Please run this script with sudo."
    echo "Usage: sudo ./Zero-to-JavaScript.sh"
    exit 1
fi

if [ ! -f /etc/fedora-release ]; then
    echo "⚠️ Warning: This script is optimized for Fedora Linux."
    read -p "Do you want to continue anyway? (y/N) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# 2. Update metadata
echo "[*] Updating DNF package metadata..."
dnf check-update || true

# 3. Install VSCodium (community telemetry-free VS Code)
echo "[*] Setting up VSCodium repository..."
rpm --import https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/-/raw/master/pub.gpg

cat <<EOF > /etc/yum.repos.d/vscodium.repo
[gitlab.com_paulcarroty_vscodium-deb-rpm-repo]
name=gitlab.com_paulcarroty_vscodium-deb-rpm-repo
baseurl=https://paulcarroty.gitlab.io/vscodium-deb-rpm-repo/rpms/
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/-/raw/master/pub.gpg
metadata_expire=1h
EOF

echo "[*] Installing VSCodium..."
dnf install -y codium

# 4. Install Zeal (offline doc browser) and tar/xz for Node extract
echo "[*] Installing Zeal and compression tools..."
dnf install -y zeal tar xz wget curl

# 5. Download and install Node.js v20.11.1 LTS binaries to /usr/local/
echo "[*] Downloading Node.js v20.11.1 LTS binaries..."
TEMP_DIR=$(mktemp -d)
cd "$TEMP_DIR"

NODE_TAR="node-v20.11.1-linux-x64.tar.xz"
NODE_URL="https://nodejs.org/dist/v20.11.1/$NODE_TAR"

if curl -s -L -f -o "$NODE_TAR" "$NODE_URL"; then
    echo "[*] Installing Node.js & NPM to /usr/local/..."
    # Extract directly into /usr/local, stripping the top-level directory
    tar -xJf "$NODE_TAR" -C /usr/local --strip-components=1
    echo "[+] Node.js and NPM successfully installed under /usr/local/bin/"
else
    echo "⚠️ Warning: Failed to download Node.js v20.11.1 binary from nodejs.org."
    echo "Falling back to Fedora standard repository Node.js installation..."
    dnf install -y nodejs npm
fi

# Clean up temp dir
cd - >/dev/null
rm -rf "$TEMP_DIR"

# 6. Set up the JS practice workspace for the non-root user
# Detect the actual user who invoked sudo
ACTUAL_USER="${SUDO_USER:-$USER}"
ACTUAL_HOME=$(eval echo "~$ACTUAL_USER")

if [ -n "$ACTUAL_USER" ] && [ "$ACTUAL_USER" != "root" ]; then
    PRACTICE_DIR="$ACTUAL_HOME/Documents/JS_Practice"
    echo "[*] Preparing workspace at $PRACTICE_DIR for user $ACTUAL_USER..."
    
    mkdir -p "$PRACTICE_DIR"
    chown -R "$ACTUAL_USER:$ACTUAL_USER" "$PRACTICE_DIR"
    
    # Create a friendly helper file in the practice directory
    cat <<EOF > "$PRACTICE_DIR/README.md"
# JavaScript Practice Workspace

Welcome to your offline JavaScript practice sandbox!

## Quick Start
1. Open this folder in VSCodium:
   \`\`\`bash
   codium ~/Documents/JS_Practice
   \`\`\`
2. Create a file, e.g., \`app.js\` and run it using Node.js:
   \`\`\`bash
   node app.js
   \`\`\`

## Offline Docs
- Open **Zeal** from your applications menu to download and browse JavaScript documentation offline.
EOF
    chown "$ACTUAL_USER:$ACTUAL_USER" "$PRACTICE_DIR/README.md"
    echo "[+] Practice workspace created."
fi

echo ""
echo "============================================="
echo "🎉 Setup Complete! JavaScript Environment Ready"
echo "============================================="
echo "Summary of installs:"
echo " - VSCodium (Open via 'codium')"
echo " - Zeal (Offline docs browser)"
echo " - Node.js ($(node -v 2>/dev/null || echo 'Not found'))"
echo " - NPM ($(npm -v 2>/dev/null || echo 'Not found'))"
echo " - Workspace: ~/Documents/JS_Practice"
echo "============================================="
