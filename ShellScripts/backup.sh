#!/bin/bash

# Author: Rishabh Dabas
# Script: Folder Backup

# Check whether folder argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Store source folder
source_dir="$1"

# Check whether folder exists
if [ ! -d "$source_dir" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

# Generate timestamp and backup filename
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
backup_file="$backup_dir/backup_$timestamp.tar.gz"

# Create compressed backup
if tar -czf "$backup_file" -C "$(dirname "$source_dir")" "$(basename "$source_dir")"; then

    # Get backup size
    size=$(du -h "$backup_file" | cut -f1)

    echo "Backup created successfully!"
    echo "Filename: $(basename "$backup_file")"
    echo "Size: $size"

    # Append success to log
    echo "$timestamp - Backup successful: $(basename "$backup_file") - Size: $size" >> "$backup_dir/backup.log"

else
    echo "Error: Backup failed."
    echo "$timestamp - Backup failed: $source_dir" >> "$backup_dir/backup.log"
    exit 1
fi