# MySQL Backup & Restore

This project provides simple scripts to back up and restore MySQL databases using `mysqldump`.

## Prerequisites

- MySQL Server installed and running
- `mysqldump` utility available in PATH
- Appropriate MySQL user permissions

## Directory Structure

```
mysql_backup/
├── backup/                 # Directory to store database backups
└── scripts/                # Scripts directory
    ├── backup_command.sh   # Script to backup the database
    └── restore_command.sh  # Script to restore the database
```

## Configuration

Edit the following variables in the scripts if needed:
- `DB_USER`: MySQL username (default: root)
- `DB_PASS`: MySQL password (default: empty)
- `DB_NAME`: Database name to backup/restore (default: company_db)
- `BACKUP_DIR`: Directory to store backups (default: ../backup)

## Usage

### Backup a Database

```bash
cd scripts
bash backup_command.sh
```

This will create a backup file in the `backup` directory with a timestamp.

### Restore a Database

```bash
cd scripts
bash restore_command.sh
```

This will:
1. Find the most recent backup file in the `backup` directory
2. Prompt for confirmation
3. Drop the existing database (if it exists)
4. Create a new database
5. Restore from the backup

## Notes

- The scripts will prompt for the MySQL password if not provided in the script
- Backup files are stored with timestamps in the filename
- The restore script will only show the most recent backup file by default
- Make sure to test the backup and restore process in a non-production environment first
