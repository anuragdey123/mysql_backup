#!/bin/bash

# MySQL database configuration
DB_USER="root"
DB_PASS=""
DB_NAME="company_db"
BACKUP_DIR="../backup"
BACKUP_FILE="${BACKUP_DIR}/${DB_NAME}_backup.sql"

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

# Perform the backup
echo "Backing up database ${DB_NAME}..."
mysqldump -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" > "$BACKUP_FILE"

# Check if backup was successful
if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup file: ${BACKUP_FILE}"
else
    echo "Error: Backup failed!"
    exit 1
fi
