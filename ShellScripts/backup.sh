#!/bin/bash
# Author: Kartik Singh (Roll No: 2601060075)
# Description: Creates a timestamped .tar.gz backup of a folder in ~/DeveloperPortfolio_Backups/ and logs the result.

set -euo pipefail

# Check that a source folder argument is provided
if [ "$#" -lt 1 ] || [ -z "${1:-}" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_FOLDER="$1"

# Verify the target folder exists
if [ ! -d "$SOURCE_FOLDER" ]; then
  echo "Error: Folder '$SOURCE_FOLDER' does not exist." >&2
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP="$(date +"%Y-%m-%d_%H-%M-%S")"
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

# Resolve physical path so symlinks and trailing slashes work cleanly with tar
REAL_SOURCE="$(cd "$SOURCE_FOLDER" && pwd -P)"
SOURCE_PARENT="$(dirname "$REAL_SOURCE")"
SOURCE_BASE="$(basename "$REAL_SOURCE")"

if tar -czf "$ARCHIVE_PATH" -C "$SOURCE_PARENT" "$SOURCE_BASE"; then
  ARCHIVE_SIZE="$(du -h "$ARCHIVE_PATH" | cut -f1)"
  echo "Backup created successfully: $ARCHIVE_NAME (Size: $ARCHIVE_SIZE)"
  echo "Saved to: $ARCHIVE_PATH"
  echo "[$(date +"%Y-%m-%d %H:%M:%S")] SUCCESS | Source: $SOURCE_FOLDER | Archive: $ARCHIVE_NAME | Size: $ARCHIVE_SIZE" >> "$LOG_FILE"
else
  echo "Error: Backup failed for '$SOURCE_FOLDER'." >&2
  echo "[$(date +"%Y-%m-%d %H:%M:%S")] FAILED | Source: $SOURCE_FOLDER" >> "$LOG_FILE"
  exit 1
fi
