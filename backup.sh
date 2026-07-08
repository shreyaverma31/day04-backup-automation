

#!/bin/bash

echo "=========================================="
echo "        BACKUP AUTOMATION"
echo "=========================================="

CURRENT_DATE=$(date +"%Y-%m-%d_%H-%M-%S")

echo "Current Date: $CURRENT_DATE"

SOURCE_DIR="source"

if [ -d "$SOURCE_DIR" ]; then
    echo "Source folder found."
else
    echo "Source folder not found!"
    exit 1
fi

BACKUP_NAME="backup_$CURRENT_DATE.tar.gz"
BACKUP_PATH="backups/$BACKUP_NAME"

echo "Backup File: $BACKUP_NAME"

echo "Creating backup..."

tar -czf "$BACKUP_PATH" "$SOURCE_DIR"

if [ $? -eq 0 ]; then
    echo " Backup created successfully!"
    echo " Location: $BACKUP_PATH"
else
    echo " Backup failed!"
    exit 1
fi

if [ $? -eq 0 ]; then
    echo "Success"
else
    echo "Failed"
fi
