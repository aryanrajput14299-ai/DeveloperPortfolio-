#!/bin/bash
# Author: Aryan Rajput
# Roll Number: 2601010074
# University: K.R. Mangalam University (Batch 2026-2030)
# Description: Creates a compressed .tar.gz backup archive of a target folder and logs the result.

set -euo pipefail

if [ $# -lt 1 ] || [ -z "${1:-}" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_DIR="$1"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source folder '$SOURCE_DIR' does not exist." >&2
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="${BACKUP_DIR}/${BACKUP_FILE}"

mkdir -p "$BACKUP_DIR"

SOURCE_ABS=$(cd "$SOURCE_DIR" && pwd)
PARENT_DIR=$(dirname "$SOURCE_ABS")
FOLDER_NAME=$(basename "$SOURCE_ABS")

if tar -czf "$BACKUP_PATH" -C "$PARENT_DIR" "$FOLDER_NAME"; then
  BACKUP_SIZE=$(du -h "$BACKUP_PATH" | awk '{print $1}')
  echo "Backup successful: ${BACKUP_FILE} (Size: ${BACKUP_SIZE}) saved in ${BACKUP_DIR}"
  echo "[${LOG_TIMESTAMP}] SUCCESS: Created ${BACKUP_FILE} (Size: ${BACKUP_SIZE}) from ${SOURCE_ABS}" >> "$LOG_FILE"
else
  echo "Error: Backup failed for '$SOURCE_DIR'." >&2
  echo "[${LOG_TIMESTAMP}] FAILED: Could not back up ${SOURCE_ABS}" >> "$LOG_FILE"
  exit 1
fi
