#!/bin/bash

set -euo pipefail

BASE_DIR="$HOME/OS-Project"
REPORT="$BASE_DIR/reports/system_report.txt"

mkdir -p "$BASE_DIR/reports"

{
    echo "=== System Information Report ==="

    echo "=== Current User ==="
    whoami

    echo "=== Date and Time ==="
    date

    echo "=== Hostname ==="
    hostname

    echo "=== Working Directory ==="
    pwd

    echo "=== Operating System ==="
    uname -a

    echo "=== Disk Usage ==="
    df -h

    echo "=== Memory Usage ==="
    free -h

    echo "=== Running Processes ==="
    ps -eo user,pid,ppid,pcpu,etime,comm

} | tee "$REPORT"

echo "Report saved to: $REPORT"