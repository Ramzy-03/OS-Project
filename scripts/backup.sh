#!/bin/bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORKSPACE="$BASE_DIR/workspace"
BACKUPS="$BASE_DIR/backups"

mkdir -p "$BACKUPS"

create_backup() {
    local source_name="${1:-documents}"

    if [[ ! "$source_name" =~ ^[a-zA-Z0-9_-]+$ ]]; then
        echo "Invalid source name."
        return 1
    fi

    local source="$WORKSPACE/$source_name"

    if [[ ! -d "$source" || -L "$source" ]]; then
        echo "Error: Invalid or missing source directory."
        return 1
    fi

    local destination
    destination=$(mktemp -d "$BACKUPS/backup_$(date +%Y%m%d_%H%M%S)_XXXXXX") || return 1

    if cp -a "$source" "$destination/"; then
        echo "Backup successful."
        echo "Location: $destination"
    else
        echo "Backup failed."
        return 1
    fi
}

restore_backup() {
    local backup_name="${1:-}"
    local file_name="${2:-}"

    if [[ ! "$backup_name" =~ ^backup_[a-zA-Z0-9_-]+$ ||
          ! "$file_name" =~ ^[a-zA-Z0-9_-]+(\.[a-zA-Z0-9_-]+)*$ ]]; then
        echo "Invalid backup or file name."
        return 1
    fi

    local backup="$BACKUPS/$backup_name"
    local source="$backup/documents/$file_name"

    if [[ -L "$backup" || -L "$backup/documents" ||
          -L "$source" || ! -f "$source" ]]; then
        echo "Error: Backup or file not found, or unsafe path."
        return 1
    fi

    local destination
    destination=$(mktemp -d "$WORKSPACE/restore_XXXXXX") || return 1

    if cp -a "$source" "$destination/"; then
        echo "Restore successful."
        echo "Location: $destination/$file_name"
    else
        echo "Restore failed."
        return 1
    fi
}

case "${1:-documents}" in
    restore)
        restore_backup "${2:-}" "${3:-}"
        ;;
    *)
        create_backup "${1:-documents}"
        ;;
esac