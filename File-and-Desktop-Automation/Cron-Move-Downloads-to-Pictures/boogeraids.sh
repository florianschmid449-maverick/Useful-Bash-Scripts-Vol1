#!/bin/bash

# Florian Schmid
# December 21 2025
# Im lazy if you dont have a cron job installed it will create one for this script
# it will move all your photos from downloads cause every guy downloads lots of pics and moves them to pictures

# --- PART 1: SELF-INSTALLATION (CRON CHECK) ---

# Get the absolute path of this specific file
SCRIPT_PATH=$(realpath "$0")

# Define the schedule: 0 19 * * * = Daily at 19:00 (7 PM)
CRON_JOB="0 19 * * * $SCRIPT_PATH"

# Check if the script path is already inside the current crontab
# 'crontab -l' lists jobs, 'grep -F' searches for the fixed string of the path
if crontab -l 2>/dev/null | grep -Fq "$SCRIPT_PATH"; then
    # It exists, strictly output for manual runs only
    if [ -t 1 ]; then echo "Cron job already active. Proceeding with move..."; fi
else
    # It does not exist, so we add it
    echo "Cron job not found. Adding daily schedule (7 PM)..."
    (crontab -l 2>/dev/null; echo "$CRON_JOB") | crontab -
    echo "Auto-run enabled."
fi

# --- PART 2: MOVE IMAGES ---

SOURCE_DIR="$HOME/Downloads"
DEST_DIR="$HOME/Pictures"

# Ensure directories exist
if [ ! -d "$SOURCE_DIR" ]; then exit 1; fi
mkdir -p "$DEST_DIR"

# Enable case-insensitive matching and nullglob
shopt -s nocaseglob nullglob

FILE_TYPES=("*.jpg" "*.jpeg" "*.png" "*.gif" "*.bmp" "*.tiff" "*.webp" "*.svg" "*.heic")

# Only print output if running manually (checks if terminal is interactive)
# This prevents your system from emailing you logs every single day
VERBOSE=false
if [ -t 1 ]; then VERBOSE=true; fi

if [ "$VERBOSE" = true ]; then echo "Scanning $SOURCE_DIR..."; fi

for pattern in "${FILE_TYPES[@]}"; do
    files=("$SOURCE_DIR"/$pattern)
    if [ ${#files[@]} -gt 0 ]; then
        # Move files without overwriting (-n)
        mv -n "$SOURCE_DIR"/$pattern "$DEST_DIR"/
        
        if [ "$VERBOSE" = true ]; then echo "Moved ${#files[@]} files matching $pattern"; fi
    fi
done

# Cleanup shell options
shopt -u nocaseglob nullglob

if [ "$VERBOSE" = true ]; then echo "Done."; fi
