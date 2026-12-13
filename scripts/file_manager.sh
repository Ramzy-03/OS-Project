#!/bin/bash

set -eu

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/workspace"

# Create directories
mkdir -p "$BASE_DIR"/{documents,images,temp}

# Create sample files
touch "$BASE_DIR/documents/notes.txt"
touch "$BASE_DIR/temp/test.txt"

# Initialize sample text if the file is empty
if [[ ! -s "$BASE_DIR/documents/notes.txt" ]]; then
    printf '%s\n' Linux Ubuntu Bash Linux Git Ubuntu \
        > "$BASE_DIR/documents/notes.txt"
fi

# Change working directory
cd "$BASE_DIR" || exit 1

# Copy, move and rename without overwriting existing files
if [[ ! -e documents/backup_notes.txt &&
      ! -e documents/copied_notes.txt &&
      ! -e temp/notes.txt ]]; then

    cp "$BASE_DIR/documents/notes.txt" "$BASE_DIR/temp/"
    mv temp/notes.txt documents/copied_notes.txt
    mv documents/copied_notes.txt documents/backup_notes.txt

else
    echo "Demo files already exist. Skipping copy and move."
fi

# Remove the designated test file
rm -f temp/test.txt

# Display final structure
echo "Final directory structure:"
tree "$BASE_DIR"

echo "File management completed successfully."