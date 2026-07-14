# VS Code Offline Setup for Fedora

![License](https://img.shields.io/badge/license-MIT-blue.svg) ![Platform](https://img.shields.io/badge/platform-Fedora%20%7C%20RHEL%20%7C%20CentOS-blue) ![Bash](https://img.shields.io/badge/language-Bash-green)

## Overview

This repository contains a setup script designed to prepare a **Fedora** (or RHEL/CentOS) Linux environment for offline software development. 

It automates the following three critical tasks:
1.  Imports the Microsoft GPG keys and adds the official VS Code repository.
2.  Installs the latest version of Visual Studio Code via `dnf`.
3.  **Pre-installs and caches** a curated list of essential extensions, ensuring your IDE is fully functional even when you disconnect from the internet.

## Features

* **Automated Install:** No need to manually configure repositories or download RPMs.
* **Offline Readiness:** Extensions are installed immediately, populating `~/.vscode/extensions` so they are available without a network connection.
* **Developer Focus:** Includes a pre-selected suite of tools for Python, Bash, C++, and Web Development.

## Included Extensions

The script automatically installs the following extensions:

| Category | Extension | Description |
| :--- | :--- | :--- |
| **Python** | `ms-python.python` | IntelliSense, linting, and debugging for Python. |
| | `ms-python.vscode-pylance` | Performant language server for Python. |
| **C/C++** | `ms-vscode.cpptools` | C/C++ IntelliSense and debugging (useful for compiling wheels). |
| **Bash** | `mads-hartmann.bash-ide-vscode` | Bash IDE support. |
| | `foxundermoon.shell-format` | Formatter for shell scripts. |
| **Web/JS** | `dbaeumer.vscode-eslint` | Integrates ESLint into VS Code. |
| | `esbenp.prettier-vscode` | Code formatter for consistent style. |
| **Utilities** | `yzhang.markdown-all-in-one` | All-in-one Markdown support (preview, shortcuts). |
| | `mhutchie.git-graph` | View a Git graph of your repository and easily perform Git actions. |

## Prerequisites

* **Operating System:** Fedora, CentOS, RHEL, or any distribution that uses `dnf` and `rpm`.
* **Permissions:** `sudo` privileges are required to import keys and install packages.
* **Internet:** An active internet connection is required *during* the execution of the script to download the initial assets.

## Usage

1.  **Clone the repository:**
    ```bash
    git clone [https://github.com/](https://github.com/)[YOUR-USERNAME]/vscode-offline-fedora.git
    cd vscode-offline-fedora
    ```

2.  **Make the script executable:**
    ```bash
    chmod +x vscodeoffline.sh
    ```

3.  **Run the script:**
    ```bash
    ./vscodeoffline.sh
    ```

## Customization

To add or remove extensions, simply edit the `extensions` array in the `vscodeoffline.sh` file:

```bash
extensions=(
    ms-python.python
    # Add your preferred extensions here
    # publisher.extension-name
)
