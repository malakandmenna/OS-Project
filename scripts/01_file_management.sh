#!/bin/bash

# Directory and File Management

PROJECT_DIR="$HOME/OS_Project"

echo "===== FILE MANAGEMENT PROJECT ====="

# Create directories
mkdir -p "$PROJECT_DIR"
mkdir -p "$PROJECT_DIR/documents"
mkdir -p "$PROJECT_DIR/reports"
mkdir -p "$PROJECT_DIR/backups"

echo "Directories created successfully"

# Create sample files
echo "First sample file" > "$PROJECT_DIR/documents/file1.txt"
echo "Second sample file" > "$PROJECT_DIR/documents/file2.txt"

# Copy file
cp "$PROJECT_DIR/documents/file1.txt" "$PROJECT_DIR/reports/"

echo "File copied successfully"

# Rename file
mv -f "$PROJECT_DIR/documents/file2.txt" "$PROJECT_DIR/documents/renamed_file.txt"

echo "File renamed successfully"

# Move file
touch "$PROJECT_DIR/documents/move_me.txt"
mv "$PROJECT_DIR/documents/move_me.txt" "$PROJECT_DIR/backups/"

echo "File moved successfully"

# Display files and directories
echo "===== DIRECTORY STRUCTURE ====="
find "$PROJECT_DIR" -maxdepth 2 -print

# Delete test file
touch "$PROJECT_DIR/documents/test_delete.txt"
rm "$PROJECT_DIR/documents/test_delete.txt"

echo "Test file deleted successfully"

echo "===== PROJECT COMPLETED ====="
