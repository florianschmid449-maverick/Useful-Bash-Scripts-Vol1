#!/bin/bash

# Define Source and Destination
SOURCE_DIR="$HOME/Downloads"
DEST_DIR="$HOME/Pictures"

# Check if Source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory $SOURCE_DIR does not exist."
    exit 1
fi

# Check if Destination directory exists, if not, create it
if [ ! -d "$DEST_DIR" ]; then
    echo "Creating directory $DEST_DIR..."
    mkdir -p "$DEST_DIR"
fi

# Enable case-insensitive pattern matching (e.g., matches .jpg AND .JPG)
shopt -s nocaseglob

# Enable nullglob so patterns that match nothing disappear (prevents errors)
shopt -s nullglob

# Define the file extensions to move
FILE_TYPES=("*.jpg" "*.jpeg" "*.png" "*.gif" "*.bmp" "*.tiff" "*.webp" "*.svg" "*.heic")

echo "Moving images from $SOURCE_DIR to $DEST_DIR..."

# Counter for moved files
count=0

# Loop through file types and move them
for pattern in "${FILE_TYPES[@]}"; do
    # check if files exist for this pattern before trying to move
    files=("$SOURCE_DIR"/$pattern)
    if [ ${#files[@]} -gt 0 ]; then
        # 'mv -n' prevents overwriting existing files in Pictures with the same name
        mv -n -v "$SOURCE_DIR"/$pattern "$DEST_DIR"/
        ((count+=${#files[@]}))
    fi
done

# Disable shell options
shopt -u nocaseglob
shopt -u nullglob

if [ $count -eq 0 ]; then
    echo "No images found to move."
else
    echo "Operation complete."
fi
