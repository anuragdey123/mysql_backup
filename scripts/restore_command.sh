#!/bin/bash

# MySQL database configuration
DB_USER="root"
DB_PASS=""
DB_NAME="company_db"
BACKUP_DIR="../backup"
BACKUP_FILE="${BACKUP_DIR}/${DB_NAME}_backup.sql"

# Check if backup file exists
if [ ! -f "$BACKUP_FILE" ]; then
    echo "Error: Backup file not found: ${BACKUP_FILE}"
    exit 1
fi

# Confirm before restoring
read -p "This will drop database ${DB_NAME} if it exists and restore from ${LATEST_BACKUP}. Continue? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]
then
    echo "Restore cancelled."
    exit 0
fi

# Drop and recreate the database
echo "Dropping and recreating database ${DB_NAME}..."
mysql -u "$DB_USER" -p"$DB_PASS" -e "DROP DATABASE IF EXISTS ${DB_NAME}; CREATE DATABASE ${DB_NAME};"

# Restore from backup
echo "Restoring database from ${BACKUP_FILE}..."
mysql -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" < "$BACKUP_FILE"

# Check if restore was successful
if [ $? -eq 0 ]; then
    echo "Restore completed successfully!"
else
    echo "Error: Restore failed!"
    exit 1
fi
