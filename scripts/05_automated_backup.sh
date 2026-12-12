#!/bin/bash

# Automated Backup and Restore

PROJECT_DIR="$HOME/OS_Project"
SOURCE="$PROJECT_DIR/documents"
BACKUP_DIR="$PROJECT_DIR/backups"

# Generate date and time
DATE=$(date +"%Y%m%d_%H%M%S")

BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"

echo "===== AUTOMATED BACKUP SYSTEM ====="

# 1. Check source directory
if [ ! -d "$SOURCE" ]; then
    echo "ERROR: Source directory does not exist."
    exit 1
fi

# 2. Create backup directory
mkdir -p "$BACKUP_DIR"

# 3. Create backup
echo "Creating backup..."

if tar -czf "$BACKUP_FILE" -C "$PROJECT_DIR" documents; then
    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
else
    echo "ERROR: Backup failed."
    exit 1
fi

# 4. Display backup contents
echo "===== BACKUP CONTENTS ====="
tar -tzf "$BACKUP_FILE"

# 5. Restore a selected file
RESTORE_DIR="$PROJECT_DIR/restore_test_$DATE"

mkdir -p "$RESTORE_DIR"

echo "===== RESTORING FILE ====="

if tar -tzf "$BACKUP_FILE" | grep -Fxq "documents/file1.txt"; then

    if tar -xzf "$BACKUP_FILE" \
        -C "$RESTORE_DIR" \
        "documents/file1.txt"; then

        echo "File restored successfully!"
        echo "Restored location: $RESTORE_DIR/documents/file1.txt"

    else
        echo "ERROR: Restore failed."
        exit 1
    fi

else
    echo "ERROR: Selected file was not found in backup."
    exit 1
fi

echo "===== BACKUP TASK COMPLETED ====="
