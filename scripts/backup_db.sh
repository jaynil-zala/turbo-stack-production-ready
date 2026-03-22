#!/bin/bash
# Backup PostgreSQL and upload to AWS S3
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="db_backup_$TIMESTAMP.sql"
S3_BUCKET="s3://your-backup-bucket/db-backups/"

echo "Dumping database..."
docker exec -t turbostack-db-1 pg_dump -U postgres turbostack > /tmp/$BACKUP_FILE

echo "Uploading to S3..."
aws s3 cp /tmp/$BACKUP_FILE $S3_BUCKET

echo "Cleaning up local file..."
rm /tmp/$BACKUP_FILE
echo "Backup complete!"
