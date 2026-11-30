#!/bin/bash
# backup_linux.sh: archive ~/assignment/linux into ~/assignment/backups/linux-<timestamp>.tar.gz

SOURCE="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
ARCHIVE="$DEST/linux-$TIMESTAMP.tar.gz"

if [ ! -d "$SOURCE" ]; then
    echo "Error: source folder $SOURCE does not exist"
    exit 1
fi

mkdir -p "$DEST"
tar -czf "$ARCHIVE" -C "$HOME/assignment" linux
echo "Backup saved: $ARCHIVE"
