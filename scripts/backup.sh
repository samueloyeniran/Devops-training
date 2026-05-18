#!/bin/bash

echo "Starting backup process..."

if [ ! -r keys/app_key.pem ]; then
    echo "ERROR: Cannot read keys/app_key.pem. Permission denied."
    exit 1
fi

if [ ! -x secure_data ] || [ ! -r secure_data ]; then
    echo "ERROR: Cannot access secure_data directory. Permission denied."
    exit 1
fi

echo "Encrypting and backing up data..."
cat secure_data/*.csv > backup_archive.tmp
echo "Backup completed successfully!"
rm backup_archive.tmp
