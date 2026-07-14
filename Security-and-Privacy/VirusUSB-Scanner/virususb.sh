#!/bin/bash

# 1. Identify the USB drive mount point
# This looks for any mount points in /run/media/ and grabs the first one found
USB_PATH=$(lsblk -no MOUNTPOINT | grep "/run/media/$USER" | head -n 1)

if [ -z "$USB_PATH" ]; then
    echo "❌ Error: No USB drive detected in /run/media/$USER."
    echo "Make sure the drive is plugged in and mounted."
    exit 1
fi

echo "🔍 Starting scan on: $USB_PATH"
echo "Checking for updates..."
sudo freshclam --quiet

echo "Scanning... (Only infected files will be shown)"
echo "-----------------------------------------------"

# 2. Run ClamScan
# -r: recursive
# -i: show only infected files
# --bell: beep if a virus is found
# --no-summary: hides the long report at the end if you want it super clean
sudo clamscan -r -i --bell "$USB_PATH"

# 3. Check the exit code
if [ $? -eq 0 ]; then
    echo "-----------------------------------------------"
    echo "✅ Scan complete. No threats found."
else
    echo "-----------------------------------------------"
    echo "⚠️ ALERT: Possible threats detected above."
fi
