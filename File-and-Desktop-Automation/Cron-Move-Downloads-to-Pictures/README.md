# Auto Image Mover (Lazy Organizer)

A Bash script designed to keep your `~/Downloads` folder clean by automatically moving image files to your `~/Pictures` directory.

It features a **self-installing cron job** mechanism—you only need to run the script once manually, and it will automatically schedule itself to run daily.

## 📋 Features

* **Self-Installing:** Checks your crontab upon execution. If the job is missing, it adds itself to the schedule automatically.
* **Daily Schedule:** Runs every day at **19:00 (7 PM)**.
* **Smart Moving:** Uses `mv -n` to prevent overwriting existing files in the destination folder.
* **Case Insensitive:** Detects `.JPG`, `.jpg`, `.PnG`, etc.
* **Context Aware:** Provides verbal feedback when run manually in the terminal, but stays silent when running in the background (cron) to prevent spamming system logs/mail.

## 📂 Supported File Types

The script currently detects and moves the following extensions:

* JPG / JPEG
* PNG
* GIF
* BMP
* TIFF
* WEBP
* SVG
* HEIC

## 🚀 Installation & Usage

1. **Download the script** (or copy the code into a file named `boogeraids.sh`).
2. **Make it executable:**
```bash
chmod +x boogeraids.sh

```


3. **Run it once manually:**
```bash
./boogeraids.sh

```


* *First Run Output:* The script will say: `Cron job not found. Adding daily schedule (7 PM)... Auto-run enabled.`
* It will then perform an immediate scan and move of your images.


4. **Forget about it:** The script will now run silently in the background every evening at 7 PM.

## ⚙️ Configuration

If you want to change the schedule or directories, edit the variables at the top of the script:

**Change the Schedule (Cron):**
Modify the `CRON_JOB` variable.

```bash
# Example: Run at 8 AM every day
CRON_JOB="0 08 * * * $SCRIPT_PATH"

```

**Change Directories:**
Modify the `SOURCE_DIR` and `DEST_DIR` variables.

```bash
SOURCE_DIR="$HOME/Downloads"
DEST_DIR="$HOME/Pictures/Sorted"

```

## 📝 Author

**Florian Schmid**

* Created: December 21, 2025

## 📄 License

This project is open-source and free to use.
