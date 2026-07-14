#!/bin/bash

# ==========================================
#  High-Quality Audio Downloader (Fedora)
#  - Auto-installs to /usr/local/bin
#  - Auto-updates yt-dlp on every run
#  - Saves to ~/Music/downloaded
# ==========================================

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# ------------------------------------------
# 1. Self-Installation Logic
# ------------------------------------------
INSTALL_DIR="/usr/local/bin"
SCRIPT_NAME="audio"  # Renamed to 'audio' for clarity
TARGET_PATH="$INSTALL_DIR/$SCRIPT_NAME"

# Check if we are running the installed version
if [ "$0" != "$TARGET_PATH" ]; then
    echo -e "${BLUE}[i] First-time setup: Installing '$SCRIPT_NAME' to system path...${NC}"
    
    # Copy current script to target
    sudo cp "$0" "$TARGET_PATH"
    sudo chmod +x "$TARGET_PATH"
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}[✓] Installed successfully!${NC}"
        echo -e "    You can now delete this file and type '${BLUE}$SCRIPT_NAME${NC}' anywhere."
        echo "---------------------------------------------------"
        # Switch execution to the installed binary immediately
        exec "$TARGET_PATH" "$@"
    else
        echo -e "${RED}[!] Installation failed. Need sudo rights.${NC}"
        exit 1
    fi
fi

# ------------------------------------------
# 2. Dependency Check & Auto-Update
# ------------------------------------------
ensure_dependencies_and_update() {
    local missing=0
    
    # Check if tools exist
    if ! command -v yt-dlp &> /dev/null; then missing=1; fi
    if ! command -v ffmpeg &> /dev/null; then missing=1; fi

    if [ $missing -eq 1 ]; then
        echo -e "${BLUE}[i] Installing dependencies (yt-dlp, ffmpeg)...${NC}"
        sudo dnf install yt-dlp ffmpeg -y
    else
        # If tools exist, user requested we update yt-dlp every time
        echo -e "${BLUE}[i] Checking for yt-dlp updates...${NC}"
        sudo dnf upgrade yt-dlp -y --quiet
    fi
}

# ------------------------------------------
# 3. Main Logic
# ------------------------------------------
ensure_dependencies_and_update

# Handle URL input (Argument vs Interactive)
if [ -n "$1" ]; then
    TARGET_URL="$1"
else
    echo -e "${BLUE}Enter the Video or Playlist URL for Audio Extraction:${NC}"
    read -r TARGET_URL
fi

if [ -z "$TARGET_URL" ]; then
    echo -e "${RED}Error: No URL provided. Exiting.${NC}"
    exit 1
fi

# ------------------------------------------
# 4. Directory Management
# ------------------------------------------
DOWNLOAD_DIR="$HOME/Music/downloaded"

# Create directory if it doesn't exist
if [ ! -d "$DOWNLOAD_DIR" ]; then
    echo -e "${BLUE}[i] Creating directory: $DOWNLOAD_DIR${NC}"
    mkdir -p "$DOWNLOAD_DIR"
fi

echo -e "${BLUE}[i] Downloading Best Quality Audio:${NC} $TARGET_URL"
echo -e "${BLUE}[i] Saving to:${NC} $DOWNLOAD_DIR"
echo "---------------------------------------------------"

# Download Command
# -x: Extract audio
# --audio-format mp3: Convert to MP3
# --audio-quality 0: Best quality (VBR)
# -P: Set path for download
yt-dlp -x --audio-format mp3 --audio-quality 0 -P "$DOWNLOAD_DIR" -o "%(title)s.%(ext)s" "$TARGET_URL"

if [ $? -eq 0 ]; then
    echo "---------------------------------------------------"
    echo -e "${GREEN}[✓] Done.${NC}"
else
    echo -e "${RED}[X] Download failed.${NC}"
fi
