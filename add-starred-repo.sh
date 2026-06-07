#!/usr/bin/env bash

# Script to add a starred repository to MYSTARS.md

if [ $# -ne 1 ]; then
    echo "Usage: $0 username/repo-name"
    exit 1
fi

REPO="$1"

# Validate the format (simple check for a slash)
if [[ ! "$REPO" =~ ^[^/]+/[^/]+$ ]]; then
    echo "Error: Repository must be in the format 'username/repo-name'"
    exit 1
fi

FILE="MYSTARS.md"

# Get the next number: if file exists and is not empty, take the last number and add 1
if [ -s "$FILE" ]; then
    # Extract the number from the last line (format: "number. [repo](link)")
    NEXT_NUM=$(tail -1 "$FILE" | grep -oE '^[0-9]+' | awk '{print $1+1}')
else
    NEXT_NUM=1
fi

# Append the new entry
echo "${NEXT_NUM}. [$REPO](https://github.com/$REPO)" >> "$FILE"

echo "Added $REPO as #$NEXT_NUM to $FILE"
