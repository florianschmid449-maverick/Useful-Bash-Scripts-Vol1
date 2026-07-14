#!/bin/bash

# 1. Import Microsoft GPG Key
echo "Importing Microsoft GPG key..."
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc

# 2. Add VS Code Repository
echo "Adding VS Code repository..."
sudo sh -c 'echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" > /etc/yum.repos.d/vscode.repo'

# 3. Update Cache and Install VS Code
echo "Installing VS Code..."
sudo dnf check-update
sudo dnf install -y code

# 4. Install Essential Extensions for Offline Use
# This ensures these tools are local before you lose internet.
echo "Installing essential extensions..."

extensions=(
    ms-python.python              # Python support
    ms-python.vscode-pylance      # Python language server
    ms-vscode.cpptools            # C/C++ support (useful for some Python wheels)
    dbaeumer.vscode-eslint        # JavaScript linting
    esbenp.prettier-vscode        # Code formatting
    mads-hartmann.bash-ide-vscode # Bash IDE support
    foxundermoon.shell-format     # Bash formatting
    yzhang.markdown-all-in-one    # Better Markdown preview
    mhutchie.git-graph            # Visualizing git logs offline
)

for ext in "${extensions[@]}"; do
    code --install-extension $ext
done

echo "----------------------------------------------------"
echo "Installation Complete!"
echo "All extensions are now cached in ~/.vscode/extensions"
echo "You are ready to work offline."#!/bin/bash

# 1. Import Microsoft GPG Key
echo "Importing Microsoft GPG key..."
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc

# 2. Add VS Code Repository
echo "Adding VS Code repository..."
sudo sh -c 'echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" > /etc/yum.repos.d/vscode.repo'

# 3. Update Cache and Install VS Code
echo "Installing VS Code..."
sudo dnf check-update
sudo dnf install -y code

# 4. Install Essential Extensions for Offline Use
# This ensures these tools are local before you lose internet.
echo "Installing essential extensions..."

extensions=(
    ms-python.python              # Python support
    ms-python.vscode-pylance      # Python language server
    ms-vscode.cpptools            # C/C++ support (useful for some Python wheels)
    dbaeumer.vscode-eslint        # JavaScript linting
    esbenp.prettier-vscode        # Code formatting
    mads-hartmann.bash-ide-vscode # Bash IDE support
    foxundermoon.shell-format     # Bash formatting
    yzhang.markdown-all-in-one    # Better Markdown preview
    mhutchie.git-graph            # Visualizing git logs offline
)

for ext in "${extensions[@]}"; do
    code --install-extension $ext
done

echo "----------------------------------------------------"
echo "Installation Complete!"
echo "All extensions are now cached in ~/.vscode/extensions"
echo "You are ready to work offline."
