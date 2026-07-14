#!/bin/bash

# Check if a URL was provided
if [ -z "$1" ]; then
  echo "Usage: $0 <url>"
  exit 1
fi

URL="$1"
DOMAIN=$(echo "$URL" | awk -F/ '{print $3}')

# Create a directory for the download to keep things organized
mkdir -p "mirrors/$DOMAIN"
cd "mirrors/$DOMAIN" || exit

echo "Starting text-only mirror of $URL..."

# Wget Command Breakdown:
# --mirror              : Turns on recursion and time-stamping (infinite depth).
# --convert-links       : Converts links to work locally (for offline viewing).
# --adjust-extension    : Adds .html extensions to filenames if they are missing (crucial for local viewing).
# --no-parent           : Do not travel up the directory tree (stay inside the specified folder).
# --execute robots=off  : Ignore robots.txt (mimics a user ignoring these rules).
# --wait=3              : Wait 3 seconds between requests.
# --random-wait         : Randomize the wait time (0.5x to 1.5x) to look less mechanical.
# --user-agent="..."    : Pretend to be Google Chrome on Windows 10.
# --header="..."        : specific headers that real browsers send.
# --reject ...          : The list of file types to SKIP (CSS, JS, Images, Fonts, Archives).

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

echo "Mirror complete. Files are located in mirrors/$DOMAIN"
