# DNF-Patience persistent-updates

A simple Bash script to help Fedora's DNF package manager play nice with flaky, high-latency, or shielded Wi-Fi connections (like those in concrete/rebar buildings).

## The Problem
By default, DNF can be a bit "impatient." If your connection drops for a second or your speed dips below a certain threshold, the transaction fails, and you often have to start your downloads over from scratch.

## The Solution
This script automates the configuration of `/etc/dnf/dnf.conf` to make Fedora more persistent. It adjusts the following parameters:

| Setting | Value | Description |
| :--- | :--- | :--- |
| `minrate` | `1000` | Only fails if speed stays below 1KB/s. |
| `timeout` | `60` | Waits 60 seconds before timing out (double the default). |
| `retries` | `10` | Attempts to resume a download 10 times before giving up. |
| `keepcache` | `True` | Keeps downloaded packages if a transaction fails, preventing re-downloads. |

## How to Use

1. **Clone or download the script:**
   ```bash
   git clone [https://github.com/yourusername/dnf-patience.git](https://github.com/yourusername/dnf-patience.git)
   cd dnf-patience
