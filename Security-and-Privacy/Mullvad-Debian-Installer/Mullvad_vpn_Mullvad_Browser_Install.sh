#!/bin/bash

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

echo "Starting Mullvad Suite (VPN + Browser) installation..."

# 1. Check for curl and install if missing
if command_exists curl; then
    echo "Curl is already installed."
else
    echo "Curl is not installed. Installing now..."
    sudo apt update && sudo apt install -y curl
fi

# 2. Download the Mullvad signing key
# (This key covers both the VPN and the Browser)
echo "Downloading Mullvad signing key..."
sudo curl -fsSLo /usr/share/keyrings/mullvad-keyring.asc https://repository.mullvad.net/deb/mullvad-keyring.asc

# 3. Add the Mullvad repository
echo "Adding Mullvad repository to sources list..."
echo "deb [signed-by=/usr/share/keyrings/mullvad-keyring.asc arch=$( dpkg --print-architecture )] https://repository.mullvad.net/deb/stable stable main" | sudo tee /etc/apt/sources.list.d/mullvad.list

# 4. Update apt and install both packages
echo "Updating package lists..."
sudo apt update

echo "Installing Mullvad VPN and Mullvad Browser..."
# We install both packages in one command.
# If you prefer the alpha version of the browser, change 'mullvad-browser' to 'mullvad-browser-alpha'
sudo apt install -y mullvad-vpn mullvad-browser

echo "Installation complete! You can now find Mullvad VPN and Browser in your application menu."
