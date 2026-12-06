#!/bin/bash

SOURCE_DIR="sample_files"
DEST_DIR="organized_files"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Directory not found"
    exit 1
fi

# Create destination directory
mkdir -p "$DEST_DIR"

# Loop through files
for file in "$SOURCE_DIR"/*
do
    if [ ! -f "$file" ]; then
        continue
    fi

    # Extract filename and extension
    filename=$(basename "$file")
    extension="${filename##*.}"

    # Classify files
    case "$extension" in
        csv)
            CATEGORY="CSV"
            ;;
        pdf)
            CATEGORY="PDF"
            ;;
        png|jpg|jpeg|gif)
            CATEGORY="Images"
            ;;
        txt)
            CATEGORY="Text"
            ;;
        zip|tar|gz)
            CATEGORY="Archives"
            ;;
        *)
            CATEGORY="Others"
            ;;
    esac

    # Create category directory
    mkdir -p "$DEST_DIR/$CATEGORY"

    # Move file
    if mv "$file" "$DEST_DIR/$CATEGORY/"; then
        echo "$filename moved successfully to $CATEGORY!"
    else
        echo "Error: Failed to move $filename"
    fi

done

echo "File organization completed!"
