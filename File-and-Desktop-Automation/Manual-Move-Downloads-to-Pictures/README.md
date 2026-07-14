Why drag and drop when you can have a bash script cleanup your downloads folder for you.

---

# Downloads to Pictures Organizer

A robust Bash script designed to automatically clean up your **Downloads** folder by moving image files to your **Pictures** directory. It handles various image formats, prevents file overwriting, and ensures your downloads folder stays clutter-free.

## 🚀 Features

* **Broad Format Support:** Moves `.jpg`, `.jpeg`, `.png`, `.gif`, `.bmp`, `.tiff`, `.webp`, `.svg`, and `.heic` files.
* **Case Insensitive:** Smartly detects files regardless of capitalization (e.g., moves both `image.png` and `IMAGE.PNG`).
* **Safety First:** Uses `mv -n` to ensure existing files in the Pictures folder are **never overwritten**. If a file with the same name exists, the new file stays in Downloads.
* **Auto-Setup:** Automatically checks if the destination directory exists and creates it if it is missing.
* **Verbose Logging:** Tells you exactly what is happening during the process and reports the total count of moved files.

## 📋 Prerequisites

* **Operating System:** Linux or macOS (Any system with Bash installed).
* **Shell:** Bash (Bourne Again SHell).

## 🛠 Installation & Usage

1. **Download the script**
Save the script file to your desired location (e.g., your home folder).
2. **Make the script executable**
Open your terminal and run the following command to give the script run permissions:
```bash
chmod +x "Florian Schmid Move Photos from Downloads to Pictures.sh"

```


3. **Run the script**
Execute the script to move your photos:
```bash
./"Florian Schmid Move Photos from Downloads to Pictures.sh"

```


*Tip: You may want to rename the file to something shorter (like `move_photos.sh`) for easier typing:*
```bash
mv "Florian Schmid Move Photos from Downloads to Pictures.sh" move_photos.sh
./move_photos.sh

```



## ⚙️ Configuration

By default, the script moves files from `$HOME/Downloads` to `$HOME/Pictures`.

To change these locations, open the script in a text editor and modify the top variables:

```bash
# Define Source and Destination
SOURCE_DIR="$HOME/Downloads"     # Change this path to your source
DEST_DIR="$HOME/Pictures"        # Change this path to your destination

```

## 📂 Supported File Types

The script currently supports the following extensions:

* `*.jpg` / `*.jpeg`
* `*.png`
* `*.gif`
* `*.bmp`
* `*.tiff`
* `*.webp`
* `*.svg`
* `*.heic`

To add more file types (e.g., `.raw`), simply add them to the `FILE_TYPES` array inside the script:

```bash
FILE_TYPES=("*.jpg" "*.jpeg" ... "*.raw")

```

## 🤖 Automation (Optional)

You can set this script to run automatically using **Cron**.

1. Open your crontab: `crontab -e`
2. Add a line to run the script every day at 8:00 PM:
```bash
0 20 * * * /path/to/your/script/move_photos.sh

```



## 📝 License

This project is open-source and available for personal use.

---

**Author:** Florian Schmid
