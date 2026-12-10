#!/bin/bash
# Author: Netra Gupta
# Purpose: Timestamped folder backup

if [ $# -ne 1 ]; then
 echo "Usage: ./backup.sh <source-folder>"
 exit 1
fi

if [ ! -d "$1" ]; then
 echo "Error: Folder does not exist."
 exit 1
fi

DEST="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$DEST"
STAMP=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE="$DEST/backup_${STAMP}.tar.gz"

if tar -czf "$ARCHIVE" -C "$(dirname "$1")" "$(basename "$1")"; then
 SIZE=$(du -h "$ARCHIVE" | cut -f1)
 echo "Backup successful: $ARCHIVE ($SIZE)"
 echo "$(date) SUCCESS $ARCHIVE" >> "$DEST/backup.log"
else
 echo "$(date) FAILED $1" >> "$DEST/backup.log"
 exit 1
fi
