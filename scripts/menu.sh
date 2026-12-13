#!/bin/bash

set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

run_task() {
    if bash "$SCRIPT_DIR/$@"; then
        echo "Task completed successfully."
    else
        echo "Task failed."
    fi
}

while true; do
    echo
    echo "================================"
    echo "      LINUX SYSTEM MANAGER"
    echo "================================"
    echo "1. File Management"
    echo "2. Search & Text Processing"
    echo "3. Permissions & Users"
    echo "4. System Information"
    echo "5. Create Backup"
    echo "6. Restore Backup"
    echo "0. Exit"
    echo "================================"

    read -rp "Select an option: " choice || exit 0

    case "$choice" in
        1)
            run_task file_manager.sh
            ;;
        2)
            run_task search.sh
            ;;
        3)
            run_task permissions.sh
            ;;
        4)
            run_task system_info.sh
            ;;
        5)
            read -rp "Source directory [documents]: " source || exit 0
            if bash "$SCRIPT_DIR/backup.sh" "${source:-documents}"; then
                echo "Task completed successfully."
            else
                echo "Task failed."
            fi
            ;;
        6)
            echo "Available backups:"
            ls -1 "$SCRIPT_DIR/../backups"

            read -rp "Backup name: " backup || exit 0
            read -rp "File name: " filename || exit 0

            if bash "$SCRIPT_DIR/backup.sh" restore "$backup" "$filename"; then
                echo "Task completed successfully."
            else
                echo "Task failed."
            fi
            ;;
        0)
            echo "Goodbye."
            exit 0
            ;;
        *)
            echo "Invalid option. Please try again."
            ;;
    esac
done