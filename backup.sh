#!/bin/bash

echo "=== Backup Script ==="

FILES=("notes.txt" "script.sh" "mytest.txt")

for FILE in "${FILES[@]}"; do
    if [ -f "$FILE" ]; then
        cp "$FILE" "${FILE}.backup"
        echo "Backed up: $FILE"
    else
        echo "Not found: $FILE"
    fi
done

echo "=== Done: $(date) ==="
