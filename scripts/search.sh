#!/bin/bash

set -eu

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORKSPACE="$BASE_DIR/workspace"
REPORT="$BASE_DIR/reports/search_report.txt"

mkdir -p "$BASE_DIR/reports"

{
    echo "=== Text Processing Report ==="
    date

    echo "=== Text Files ==="
    find "$WORKSPACE" -type f -name "*.txt"

    echo "=== File Count ==="
    find "$WORKSPACE" -type f -name "*.txt" | wc -l

    echo "=== Search Results ==="
    grep -rn --include="*.txt" "Linux" "$WORKSPACE" || true

    echo "=== First Lines ==="
    head "$WORKSPACE/documents/notes.txt"

    echo "=== Last Lines ==="
    tail "$WORKSPACE/documents/notes.txt"

    echo "=== Sorted Unique Lines ==="
    sort "$WORKSPACE/documents/notes.txt" | uniq

    echo "=== Line Count ==="
    wc -l "$WORKSPACE/documents/notes.txt"

} | tee "$REPORT"

echo "Report saved to: $REPORT"