#!/bin/bash

# --- Python Learning Environment Setup for Fedora ---
# Florian Schmid
# 1-24-26
# Offline script for installing everything needed to learn to code with python # # so its all on your laptop ready to go without needing an internet connection
echo "Starting setup... This will require your sudo password."

# 1. Update the system repositories
sudo dnf update -y

# 2. Install Python 3 and essential development tools
# python3-devel is included so you can compile small C-extensions if a book requires it.
sudo dnf install -y python3 python3-pip python3-idle python3-devel git

# 3. Install Beginner-Friendly IDEs
# Thonny is perfect for 8GB RAM; it has a built-in variable tracker.
# IDLE is the standard mentioned in almost every Python "Getting Started" book.
sudo dnf install -y thonny

# 4. Install Common "Learning" Libraries
# Installing these via DNF ensures they are available offline system-wide.
echo "Installing common libraries used in Python textbooks..."
sudo dnf install -y \
    python3-numpy \
    python3-matplotlib \
    python3-requests \
    python3-pandas \
    python3-pygame \
    python3-pillow

# 5. Final Verification
echo "--------------------------------------"
echo "Setup Complete!"
python3 --version
pip3 --version
echo "To start coding, search for 'Thonny' or 'IDLE' in your applications menu."
