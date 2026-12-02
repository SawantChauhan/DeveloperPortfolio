#!/bin/bash
# Author: Sawant Chauhan

if [ "$#" -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

mkdir -p "$BACKUP_DIR"

if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Folder '$SOURCE_FOLDER' does not exist."
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED: Source '$SOURCE_FOLDER' not found" >> "$LOG_FILE"
    exit 1
fi

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"

if [ $? -eq 0 ]; then
    ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
    echo "Backup created successfully: $ARCHIVE_PATH (Size: $ARCHIVE_SIZE)"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: Created $ARCHIVE_NAME ($ARCHIVE_SIZE) from $SOURCE_FOLDER" >> "$LOG_FILE"
else
    echo "Error: Backup failed."
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED: Could not create $ARCHIVE_NAME from $SOURCE_FOLDER" >> "$LOG_FILE"
    exit 1
fi