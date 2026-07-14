# 📂 Google Drive Empty Folder Cleaner

A lightweight **Google Apps Script** utility to automatically declutter your Google Drive by removing folders that contain no files and no sub-folders.

---

## 🚀 Overview

[cite_start]This script iterates through your Google Drive directories to identify and "trash" empty folders[cite: 1]. [cite_start]It is designed to be a simple, one-click solution for maintaining a clean file hierarchy without the risk of permanent data loss, as it utilizes the Drive's built-in Trash system[cite: 3].

### Key Logic
[cite_start]The script ensures a folder is truly empty before taking action by verifying two conditions[cite: 2]:
* [cite_start]**No Files:** The folder contains zero files[cite: 2].
* [cite_start]**No Sub-folders:** The folder contains zero nested directories[cite: 2].

---

## 🛠️ Installation & Usage

1.  **Open Apps Script:** Navigate to [script.google.com](https://script.google.com).
2.  **Create Project:** Click **New Project**.
3.  **Paste Code:** Copy the script into the `Code.gs` file.
4.  **Save:** Name the project (e.g., "Drive Cleanup").
5.  **Run:** Click the **Run** button in the toolbar.
    * *First-run Note: Google will prompt you to authorize the script to manage your Drive files.*

---

## 💻 Code Reference

The core functionality relies on the following logic:

| Action | Method | Description |
| :--- | :--- | :--- |
| **Iterate** | `DriveApp.getFolders()` | [cite_start]Retrieves all folders in your Drive[cite: 1]. |
| **Validate** | `!folder.getFiles().hasNext()` | [cite_start]Checks if the folder has no files[cite: 2]. |
| **Validate** | `!folder.getFolders().hasNext()` | [cite_start]Checks if the folder has no sub-folders[cite: 2]. |
| **Trash** | `folder.setTrashed(true)` | [cite_start]Moves the validated folder to the Trash[cite: 3]. |

---

## 📋 Execution Logs
[cite_start]The script uses `Logger.log` to provide transparency during the cleanup process[cite: 2]. You can view which folders were moved to the trash by checking the **Execution Log** at the bottom of the Apps Script editor.

> [!TIP]
> Items moved to the Trash by this script will remain there for 30 days (per Google's standard policy) before being permanently deleted, giving you a safety net if a folder was trashed by mistake.

---

## 🛡️ License
This project is open-source and free to use.
