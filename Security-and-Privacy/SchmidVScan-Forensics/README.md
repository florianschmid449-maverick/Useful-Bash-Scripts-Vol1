# schmidvscan

**schmidvscan** is an automated digital forensics and static analysis tool designed for Linux systems. It provides a secure, streamlined way to analyze suspicious files (like polyglots or weaponized media files) without executing them. 

The script automatically extracts metadata, hunts for hidden steganography payloads, pulls readable strings, generates file hashes, and runs a ClamAV signature scan—compiling all findings into a clean, timestamped text report.

## Features

- **Automated Dependency Management:** Installs required forensic tools via `dnf` and updates ClamAV definitions on setup.
- **Global Execution:** Installs itself to `/usr/local/bin/` so it can be run from any directory.
- **Deep Static Analysis:** - `file`: Verifies the true file type to catch disguised executables.
  - `sha256sum`: Generates a hash for threat intelligence lookups.
  - `exiftool`: Extracts embedded metadata.
  - `binwalk`: Scans for hidden files or appended executable headers.
  - `strings`: Filters raw binary text for suspicious URLs, IPs, or shell commands.
  - `clamscan`: Performs a local antivirus signature check.
- **Batch Processing:** Can scan individual files or iterate through entire directories.

## Prerequisites

This script is built for `dnf`-based package managers (Fedora, RHEL, CentOS). It will automatically install the following packages during setup:
- `file`
- `coreutils`
- `perl-Image-ExifTool`
- `binwalk`
- `binutils`
- `clamav`
- `clamav-update`

## Installation

1. Clone the repository or download the script:
   ```bash
   git clone [https://github.com/yourusername/schmidvscan.git](https://github.com/yourusername/schmidvscan.git)
   cd schmidvscan
