#!/usr/bin/env bash
set -e

# December 21 2025
# By Florian Schmid
# Needed a quick backup script to dump as much information from an unrooted phone as fast as possible

BACKUP_ROOT="$HOME/samsung_backup_$(date +%Y%m%d_%H%M%S)"
ADB_BACKUP="$BACKUP_ROOT/adb"
FILES_BACKUP="$BACKUP_ROOT/files"
APPS_BACKUP="$BACKUP_ROOT/apks"
META="$BACKUP_ROOT/meta"

mkdir -p "$ADB_BACKUP" "$FILES_BACKUP" "$APPS_BACKUP" "$META"

echo "======================================="
echo " Samsung Maximum Backup (No Root)"
echo "======================================="

command -v adb >/dev/null || { echo "adb not found"; exit 1; }

adb start-server
adb wait-for-device

MODEL=$(adb shell getprop ro.product.model | tr -d '\r')
ANDROID=$(adb shell getprop ro.build.version.release | tr -d '\r')
SERIAL=$(adb get-serialno)

echo "Model: $MODEL" | tee "$META/device.txt"
echo "Android: $ANDROID" | tee -a "$META/device.txt"
echo "Serial: $SERIAL" | tee -a "$META/device.txt"

echo
echo "⚠️  UNLOCK YOUR PHONE and accept prompts"
echo

# -------------------------------------------------
# 1️⃣ Full ADB backup (best possible)
# -------------------------------------------------
echo "[1/6] Creating ADB system backup..."
adb backup \
    -apk \
    -obb \
    -shared \
    -all \
    -f "$ADB_BACKUP/full.ab" || true

# -------------------------------------------------
# 2️⃣ Shared storage (manual pull)
# -------------------------------------------------
echo "[2/6] Pulling shared storage..."

for DIR in DCIM Download Documents Movies Music Pictures WhatsApp Telegram Signal Android/data Android/media
do
    adb pull "/sdcard/$DIR" "$FILES_BACKUP/" 2>/dev/null || true
done

# -------------------------------------------------
# 3️⃣ Installed APK extraction
# -------------------------------------------------
echo "[3/6] Extracting installed APKs..."

adb shell pm list packages -f | sed 's/package://' > "$META/packages.txt"

while read -r line; do
    APK_PATH=$(echo "$line" | cut -d= -f1)
    PKG=$(echo "$line" | cut -d= -f2)
    adb pull "$APK_PATH" "$APPS_BACKUP/${PKG}.apk" 2>/dev/null || true
done < "$META/packages.txt"

# -------------------------------------------------
# 4️⃣ SMS / Call logs (permission-based)
# -------------------------------------------------
echo "[4/6] Attempting SMS & call log backup..."

adb shell content query \
    --uri content://sms \
    > "$META/sms.txt" 2>/dev/null || true

adb shell content query \
    --uri content://call_log/calls \
    > "$META/calls.txt" 2>/dev/null || true

# -------------------------------------------------
# 5️⃣ Device & system info
# -------------------------------------------------
echo "[5/6] Collecting system info..."

adb shell getprop > "$META/getprop.txt"
adb shell dumpsys > "$META/dumpsys.txt"
adb shell df > "$META/storage.txt"
adb shell mount > "$META/mounts.txt"

# -------------------------------------------------
# 6️⃣ Checksums
# -------------------------------------------------
echo "[6/6] Generating checksums..."

find "$BACKUP_ROOT" -type f -exec sha256sum {} \; > "$BACKUP_ROOT/SHA256SUMS.txt"

echo
echo "======================================="
echo " Backup Complete"
echo " Location: $BACKUP_ROOT"
echo "======================================="

