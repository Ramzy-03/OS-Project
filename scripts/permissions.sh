#!/bin/bash

set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEST_DIR="$BASE_DIR/workspace/permissions"
REPORT="$BASE_DIR/reports/permissions_report.txt"

mkdir -p "$TEST_DIR" "$BASE_DIR/reports"
touch "$TEST_DIR/test.txt"

{
    echo "=== Permissions & User Report ==="
    date

    echo "=== Before Modification ==="
    ls -ld "$TEST_DIR"
    ls -l "$TEST_DIR/test.txt"

    chmod 750 "$TEST_DIR"
    chmod 640 "$TEST_DIR/test.txt"

    echo "=== After Modification ==="
    ls -ld "$TEST_DIR"
    ls -l "$TEST_DIR/test.txt"

    echo "=== Current User ==="
    whoami
    id

    echo "=== User Groups ==="
    groups

    echo "=== User Information ==="
    getent passwd "$(whoami)"

    echo "=== Group Information ==="
    getent group "$(id -gn)"

} | tee "$REPORT"

echo "Report saved to: $REPORT"