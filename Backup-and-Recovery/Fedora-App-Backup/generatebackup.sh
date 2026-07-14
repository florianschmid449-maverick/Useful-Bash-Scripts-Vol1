#!/bin/bash

OUTPUT_SCRIPT="restore_fedora_apps.sh"

echo "Scouting your Fedora system for installed apps..."
echo "Generating restore script at: $OUTPUT_SCRIPT"

# 1. Initialize the restore script with a shebang and basic updates
cat << 'EOF' > "$OUTPUT_SCRIPT"
#!/bin/bash
# Automatically Generated Fedora App Restoration Script

echo "Step 1: Updating base system..."
sudo dnf upgrade -y

# Uncomment the next lines if you use RPM Fusion (highly recommended for media codecs/drivers)
# echo "Step 1.5: Adding RPM Fusion repositories..."
# sudo dnf install -y https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
# sudo dnf upgrade --refresh -y

echo "Step 2: Installing DNF packages..."
EOF

# 2. Fetch explicitly user-installed DNF packages
# We use repoquery to ignore dependencies and core OS files
echo "-> Fetching DNF packages..."
DNF_PACKAGES=$(dnf repoquery --userinstalled --qf '%{name}' | tr '\n' ' ')

if [ -n "$DNF_PACKAGES" ]; then
    echo "sudo dnf install -y $DNF_PACKAGES" >> "$OUTPUT_SCRIPT"
else
    echo "echo 'No user-installed DNF packages found.'" >> "$OUTPUT_SCRIPT"
fi

# 3. Fetch user-installed Flatpaks (if Flatpak is installed)
if command -v flatpak &> /dev/null; then
    echo "-> Fetching Flatpak apps..."
    # Grabs just the application IDs (e.g., com.spotify.Client)
    FLATPAK_PACKAGES=$(flatpak list --app --columns=application | tr '\n' ' ')
    
    if [ -n "$FLATPAK_PACKAGES" ]; then
        cat << 'EOF' >> "$OUTPUT_SCRIPT"

echo "Step 3: Installing Flatpak applications..."
# Ensure Flathub repository is enabled
sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
EOF
        echo "flatpak install -y flathub $FLATPAK_PACKAGES" >> "$OUTPUT_SCRIPT"
    fi
fi

# 4. Make the generated script executable
chmod +x "$OUTPUT_SCRIPT"

echo "====================================================="
echo "Success! '$OUTPUT_SCRIPT' has been created."
echo "Move this file to a USB drive or cloud storage."
echo "When you reinstall Fedora, just run: ./$OUTPUT_SCRIPT"
echo "====================================================="
