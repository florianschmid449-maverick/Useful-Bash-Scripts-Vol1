📖 README.md
Fedora JavaScript Bootstrap
An automated environment setup script designed for developers moving to a fresh Fedora installation. This script prioritizes performance and essential tooling, making it ideal for systems with limited resources (e.g., 8GB RAM).

🚀 What it installs
Node.js (v20.11.1 LTS): The runtime for executing JavaScript outside the browser.

VSCodium: The community-driven, telemetry-free distribution of VS Code—optimized for lower memory usage.

Zeal: An offline documentation browser to keep your workflow fast.

NPM: Package manager for JavaScript dependencies.

🛠️ Prerequisites
OS: Fedora (uses dnf package manager).

Privileges: Sudo access is required for system-level installations.

⚡ Quick Start
Clone the repository:

Bash
git clone https://github.com/your-username/Useful-Bash-Scripts-Vol1.git
cd Useful-Bash-Scripts-Vol1/System-Setup-and-Bootstraps/Zero-to-JavaScript-Fedora
Make the script executable:

Bash
chmod +x Zero-to-JavaScript.sh
Run the script:

Bash
./Zero-to-JavaScript.sh
📁 Structure Created
The script doesn't just install software; it prepares your workspace:

System Binaries: Node and NPM are moved to /usr/local/.

Workspace: Creates a dedicated practice folder at ~/Documents/JS_Practice.
