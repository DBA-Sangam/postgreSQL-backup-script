#!/bin/bash
# PostgreSQL Restore Script
# Author: Sangam
# Date: $(date +%Y-%m-%d)
# Description: Restore a PostgreSQL database from a backup file.

# ===== Configuration =====
DB_NAME="Customer"
DB_USER="Postgres"
DB_HOST="localhost"
BACKUP_FILE="$1"   # Pass the backup file as the first argument

# ===== Usage Check =====
if [ -z "$BACKUP_FILE" ]; then
    echo "Usage: $0 <backup_file.sql>"
    exit 1
fi

# ===== Confirm Restore =====
echo "You are about to restore database: $DB_NAME"
echo "From backup file: $BACKUP_FILE"
read -p "Are you sure? (y/n): " CONFIRM
if [ "$CONFIRM" != "y" ]; then
    echo "Restore cancelled."
    exit 1
fi

# ===== Drop and Recreate Database =====
echo "Dropping database $DB_NAME..."
dropdb -U $DB_USER -h $DB_HOST $DB_NAME

echo "Creating database $DB_NAME..."
createdb -U $DB_USER -h $DB_HOST $DB_NAME

# ===== Restore Backup =====
echo "Restoring database from $BACKUP_FILE..."
psql -U $DB_USER -h $DB_HOST $DB_NAME < $BACKUP_FILE

if [ $? -eq 0 ]; then
    echo "Restore successful!"
else
    echo "Restore failed!"
    exit 1
fi
