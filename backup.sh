#!/bin/bash
# PostgreSQL Backup Script
# Author: Sangam
# Date: $(date +%Y-%m-%d)
# Description: Backup a PostgreSQL database into a timestamped file.

# ===== Configuration =====
DB_NAME="your_database_name"
DB_USER="your_db_username"
DB_HOST="localhost"
BACKUP_DIR="/home/youruser/db_backups"
DATE=$(date +%Y%m%d_%H%M%S)
FILENAME="${DB_NAME}_backup_${DATE}.sql"

# ===== Create Backup Directory if not exists =====
mkdir -p $BACKUP_DIR

# ===== Run Backup =====
echo "Starting backup for database: $DB_NAME"
pg_dump -U $DB_USER -h $DB_HOST $DB_NAME > $BACKUP_DIR/$FILENAME

if [ $? -eq 0 ]; then
    echo "Backup successful! File saved as $BACKUP_DIR/$FILENAME"
else
    echo "Backup failed!"
    exit 1
fi

# ===== Optional: Delete backups older than 7 days =====
find $BACKUP_DIR -type f -name "*.sql" -mtime +7 -exec rm {} \;

echo "Old backups cleaned. Done!"
