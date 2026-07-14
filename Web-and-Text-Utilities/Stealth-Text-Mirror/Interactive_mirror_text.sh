#!/bin/bash

# Clear the screen for a clean interface
clear

echo "==========================================="
echo "   Stealth Text-Only Website Mirroring"
echo "==========================================="
echo ""

# Ask the user for the URL
read -p "Enter the URL to mirror: " URL

# Basic check to ensure a URL was actually entered
if [ -z "$URL" ]; then
  echo "Error: No URL provided. Exiting."
  exit 1
fi

# Extract the domain name for folder creation
# This handles both http:// and https:// and removes paths
DOMAIN=$(echo "$URL" | awk -F/ '{print $3}')

# If DOMAIN is empty (e.g. if user didn't type http://), try to handle that
if [ -z "$DOMAIN" ]; then
    DOMAIN=$URL
fi

# Create a directory for the download
mkdir -p "mirrors/$DOMAIN"
cd "mirrors/$DOMAIN" || exit

echo ""
echo "-------------------------------------------"
echo "Target: $DOMAIN"
echo "Mode:   HTML Only (No CSS/JS/Images)"
echo "Agent:  Mimicking Chrome on Windows 10"
echo "-------------------------------------------"
echo "Starting download... (Press Ctrl+C to stop)"
echo ""

# Wget Command
wget \
  --mirror \
  --convert-links \
  --adjust-extension \
  --no-parent \
  --execute robots=off \
  --wait=4 \
  --random-wait \
  --user-agent="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36" \
  --header="Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,*/*;q=0.8" \
  --header="Accept-Language: en-US,en;q=0.5" \
  --header="Connection: keep-alive" \
  --reject "css,js,jpg,jpeg,png,gif,bmp,ico,svg,webp,woff,woff2,ttf,eot,mp4,avi,mp3,pdf,zip,rar,tar,gz,7z,exe,dmg,iso" \
  "$URL"

echo ""
echo "==========================================="
echo "Mirror complete."
echo "Files are saved in: $(pwd)"
echo "==========================================="
