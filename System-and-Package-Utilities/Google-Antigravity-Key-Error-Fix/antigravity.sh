#!/bin/bash

# 1. FIX THE "QUESTING" TYPO IN SOURCES.LIST
# ------------------------------------------
# Get the actual Ubuntu codename (e.g., "noble", "jammy")
CODENAME=$(lsb_release -cs)

echo "Detected Ubuntu version: $CODENAME"
echo "Fixing 'questing' typo in /etc/apt/sources.list..."

# Backup the file first just in case
sudo cp /etc/apt/sources.list /etc/apt/sources.list.bak

# Replace 'questing' with the correct codename
sudo sed -i "s/questing/$CODENAME/g" /etc/apt/sources.list

echo "Typo fixed."

# 2. SETUP GOOGLE ANTIGRAVITY REPO & KEYS
# ---------------------------------------
echo "Setting up Google Antigravity keys and repository..."

# Create keyrings directory if it doesn't exist
sudo mkdir -p /etc/apt/keyrings

# Download the official Google signing key and convert it for apt
curl -fsSL https://us-central1-apt.pkg.dev/doc/repo-signing-key.gpg | sudo gpg --dearmor --yes -o /etc/apt/keyrings/antigravity-repo-key.gpg

# Create the clean repository file
echo "deb [signed-by=/etc/apt/keyrings/antigravity-repo-key.gpg] https://us-central1-apt.pkg.dev/projects/antigravity-auto-updater-dev/ antigravity-debian main" | sudo tee /etc/apt/sources.list.d/google-antigravity.list > /dev/null

# 3. UPDATE AND INSTALL
# ---------------------
echo "Updating package lists..."
sudo apt update

echo "Installing Antigravity..."
sudo apt install -y antigravity

echo "Done! You can now run 'antigravity' from your terminal."
