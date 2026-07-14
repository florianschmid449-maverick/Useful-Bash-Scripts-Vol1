#!/bin/bash

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

echo "Starting Mullvad Suite (VPN + Browser) installation for Fedora..."

# 1. Check for dnf-plugins-core (needed for config-manager)
if command_exists dnf; then
    echo "DNF detected. Ensuring dnf-plugins-core is installed..."
    sudo dnf install -y dnf-plugins-core
else
    echo "Error: This script is intended for Fedora/DNF-based systems."
    exit 1
fi

# 2. Add the Mullvad repository
# Fedora uses .repo files in /etc/yum.repos.d/
echo "Adding Mullvad repository..."
sudo dnf config-manager --add-repo https://repository.mullvad.net/rpm/stable/mullvad.repo

# 3. Import the Mullvad signing key
echo "Importing Mullvad GPG key..."
sudo rpm --import https://repository.mullvad.net/rpm/mullvad-keyring.asc

# 4. Update and install both packages
echo "Installing Mullvad VPN and Mullvad Browser..."
# Note: If you prefer the alpha version, change 'mullvad-browser' to 'mullvad-browser-alpha'
sudo dnf install -y mullvad-vpn mullvad-browser

echo "--------------------------------------------------------"
echo "Installation complete!"
echo "You can now find Mullvad VPN and Browser in your application menu."
