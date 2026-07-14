#!/bin/bash
# set -e  <-- We are keeping this commented out

# By Florian Schmid
# Automated Youtube Channel Downloader
# Downloads videos in 480p and subtitles but you can modify how you want
# December 21 2025

# -----------------------------------------------------------------
# --- 🔴 EDIT THIS LIST: Add your channel URLs below ---
# -----------------------------------------------------------------
CHANNELS_TO_DOWNLOAD=(
  "https://www.youtube.com/@FlorianSchmid-Swede/videos"
)

# -----------------------------------------------------------------
# --- ⚙️ The Download Script (No edits needed below) ---
# -----------------------------------------------------------------
echo "Starting channel archive process..."

# Loop through every URL in the CHANNELS_TO_DOWNLOAD list
for channel_url in "${CHANNELS_TO_DOWNLOAD[@]}"; do

  echo "" # Add a blank line for readability
  echo "======================================================="
  echo "Processing Channel: $channel_url"
  echo "======================================================="

  # This is the main command
  yt-dlp -i \
    --download-archive "%(channel)s_archive.txt" \
    --match-filter "!is_short" \
    -f 'bv[height<=480]+ba' \
    --keep-video \
    --limit-rate 1M \
    --js-runtimes node:/usr/bin/nodejs \
    --sub-langs en \
    --write-subs --write-auto-subs \
    --embed-subs --add-metadata \
    -o "%(channel)s/%(upload_date)s - %(title)s.%(ext)s" \
    "$channel_url"
    
  echo "✅ Finished processing $channel_url."

  # --- Pause for user (Commented out) ---
  # echo ""
  # read -p "Press any key to continue to the next channel..." -n 1 -s
  # echo ""
  # --- End of pause ---

done

echo ""
echo "======================================================="
echo "All channels processed. Script complete."
echo "======================================================="
