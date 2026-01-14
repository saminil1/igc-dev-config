#!/bin/bash
# IGC Cert Database Restore Script
# Usage: ./restore-db.sh <database_name> <backup_file>

MYSQL_CONTAINER="igcert-mysql"
MYSQL_USER="root"
MYSQL_PASS="igcert2026"

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: ./restore-db.sh <database_name> <backup_file>"
    echo "Example: ./restore-db.sh igcert /home/ec2-user/backups/igcert_20260114.sql"
    exit 1
fi

DB_NAME=$1
BACKUP_FILE=$2

if [ ! -f "$BACKUP_FILE" ]; then
    echo "Error: Backup file not found: $BACKUP_FILE"
    exit 1
fi

echo "Restoring $DB_NAME from $BACKUP_FILE..."
docker exec -i $MYSQL_CONTAINER mysql -u$MYSQL_USER -p$MYSQL_PASS $DB_NAME < $BACKUP_FILE

if [ $? -eq 0 ]; then
    echo "Database $DB_NAME restored successfully!"
else
    echo "Error: Failed to restore database"
    exit 1
fi
