#!/bin/bash
# IGC Cert Database Backup Script
# Usage: ./backup-db.sh [database_name]

BACKUP_DIR="/home/ec2-user/backups"
DATE=$(date +%Y%m%d_%H%M%S)
MYSQL_CONTAINER="igcert-mysql"
MYSQL_USER="root"
MYSQL_PASS="igcert2026"

# Create backup directory if not exists
mkdir -p $BACKUP_DIR

if [ -z "$1" ]; then
    # Backup all databases
    DATABASES="igcert gicert gpcert dnatec rustest"
    for DB in $DATABASES; do
        echo "Backing up $DB..."
        docker exec $MYSQL_CONTAINER mysqldump -u$MYSQL_USER -p$MYSQL_PASS $DB > "$BACKUP_DIR/${DB}_${DATE}.sql"
    done
    echo "All databases backed up to $BACKUP_DIR"
else
    # Backup specific database
    echo "Backing up $1..."
    docker exec $MYSQL_CONTAINER mysqldump -u$MYSQL_USER -p$MYSQL_PASS $1 > "$BACKUP_DIR/${1}_${DATE}.sql"
    echo "Database $1 backed up to $BACKUP_DIR/${1}_${DATE}.sql"
fi
