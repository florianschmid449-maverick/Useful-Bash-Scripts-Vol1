#!/bin/bash
# Author: Florian Schmid
# Email: FlorianSchmid449@gmail.com
# Date: $(date +%Y-%m-%d)
# Description: Automated static analysis and ClamAV scanning tool.

# --- INSTALLATION BLOCK ---
if [[ "$1" == "--install" ]]; then
    echo "[*] Installing schmidvscan to /usr/local/bin..."
    sudo cp "$0" /usr/local/bin/schmidvscan
    sudo chmod +x /usr/local/bin/schmidvscan
    
    echo "[*] Checking and installing required packages..."
    sudo dnf install -y file coreutils perl-Image-ExifTool binwalk binutils clamav clamav-update
    
    echo "[*] Updating ClamAV database (this might take a moment)..."
    sudo freshclam
    
    echo "[+] Installation complete! You can now run 'schmidvscan <target>' from anywhere."
    exit 0
fi

# --- MAIN EXECUTION BLOCK ---
TARGET="$1"
REPORT="schmidvscan_report_$(date +%Y%m%d_%H%M%S).txt"

if [[ -z "$TARGET" ]]; then
    echo "Usage: schmidvscan <file_or_directory>"
    echo "       schmidvscan --install (Run this first to set up)"
    exit 1
fi

if [[ ! -e "$TARGET" ]]; then
    echo "[-] Error: Target '$TARGET' does not exist."
    exit 1
fi

echo "==================================================" > "$REPORT"
echo "  SCHMIDVSCAN FORENSIC REPORT" >> "$REPORT"
echo "  Date: $(date)" >> "$REPORT"
echo "  Target: $TARGET" >> "$REPORT"
echo "==================================================" >> "$REPORT"
echo "" >> "$REPORT"

echo "[*] Initializing scan on $TARGET..."
echo "[*] Report will be saved to: $REPORT"

# Function to process a single file
scan_file() {
    local FILE="$1"
    echo "--------------------------------------------------" >> "$REPORT"
    echo "Analyzing File: $FILE" >> "$REPORT"
    echo "--------------------------------------------------" >> "$REPORT"
    
    echo "[+] Running File Type Check..." >> "$REPORT"
    file "$FILE" >> "$REPORT" 2>&1
    echo "" >> "$REPORT"
    
    echo "[+] Generating SHA-256 Hash..." >> "$REPORT"
    sha256sum "$FILE" >> "$REPORT" 2>&1
    echo "" >> "$REPORT"
    
    echo "[+] Extracting Metadata (ExifTool)..." >> "$REPORT"
    exiftool "$FILE" >> "$REPORT" 2>&1
    echo "" >> "$REPORT"
    
    echo "[+] Checking for Hidden Files/Polyglots (Binwalk)..." >> "$REPORT"
    binwalk "$FILE" >> "$REPORT" 2>&1
    echo "" >> "$REPORT"
    
    echo "[+] Extracting Suspicious Strings (Filtering for URLs/Executables)..." >> "$REPORT"
    strings "$FILE" | grep -iE 'http|\.exe|\.sh|\.cmd|cmd\.exe|/bin/bash' | head -n 20 >> "$REPORT" 2>&1
    echo "    (Output limited to 20 potential hits to keep report clean)" >> "$REPORT"
    echo "" >> "$REPORT"
    
    echo "[+] Running ClamAV Signature Scan..." >> "$REPORT"
    clamscan --no-summary "$FILE" >> "$REPORT" 2>&1
    echo "" >> "$REPORT"
}

# Check if target is directory or file
if [[ -d "$TARGET" ]]; then
    echo "[*] Target is a directory. Scanning all files inside..."
    # Find all files, avoiding recursive loops in huge directories for safety
    find "$TARGET" -type f | while read -r f; do
        scan_file "$f"
    done
else
    scan_file "$TARGET"
fi

echo "==================================================" >> "$REPORT"
echo "  END OF REPORT" >> "$REPORT"
echo "==================================================" >> "$REPORT"

echo "[+] Scan complete! Review your results in: $REPORT"
