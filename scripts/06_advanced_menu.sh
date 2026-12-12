#!/bin/bash

# Advanced Menu Driven Script

PROJECT_DIR="$HOME/OS_Project"
DOCUMENTS="$PROJECT_DIR/documents"
SCRIPTS="$PROJECT_DIR/scripts"

# Positional argument
TARGET_DIR="${1:-$DOCUMENTS}"

# Validate directory
if [ ! -d "$TARGET_DIR" ]; then
    echo "ERROR: Directory does not exist."
    exit 1
fi

# Function 1: Display menu
show_menu() {
    echo ""
    echo "================================"
    echo "       OS PROJECT MENU"
    echo "================================"
    echo "1. List files"
    echo "2. Search for a word"
    echo "3. Show system information"
    echo "4. Create a new text file"
    echo "5. Run automated backup"
    echo "6. Show directory permissions"
    echo "7. Exit"
    echo "================================"
}

# Function 2: List files
list_files() {
    echo "Files in $TARGET_DIR:"
    ls -la "$TARGET_DIR"
}

# Function 3: Search for a word
search_word() {
    read -r -p "Enter word to search: " WORD

    if [ -z "$WORD" ]; then
        echo "ERROR: Empty search word."
        return 1
    fi

    if grep -rn -- "$WORD" "$TARGET_DIR"; then
        echo "Search completed."
    else
        echo "Word not found."
    fi
}

# Function 4: Show system information
system_info() {
    bash "$SCRIPTS/04_system_report.sh"
}

# Function 5: Create a text file safely
create_file() {
    read -r -p "Enter file name: " FILENAME

    if [[ ! "$FILENAME" =~ ^[a-zA-Z0-9._-]+$ ]]; then
        echo "ERROR: Invalid file name."
        return 1
    fi

    if [ -e "$TARGET_DIR/$FILENAME" ]; then
        echo "ERROR: File already exists."
        return 1
    fi

    if touch "$TARGET_DIR/$FILENAME"; then
        echo "File created successfully."
    else
        echo "ERROR: Could not create file."
        return 1
    fi
}

# Function 6: Run backup
run_backup() {
    bash "$SCRIPTS/05_automated_backup.sh"
}

# Function 7: Display permissions
show_permissions() {
    ls -ld "$TARGET_DIR"
}

# Main menu loop
while true
do
    show_menu

    read -r -p "Choose an option (1-7): " CHOICE

    case "$CHOICE" in
        1)
            list_files
            ;;
        2)
            search_word
            ;;
        3)
            system_info
            ;;
        4)
            create_file
            ;;
        5)
            run_backup
            ;;
        6)
            show_permissions
            ;;
        7)
            echo "Thank you for using OS Project!"
            exit 0
            ;;
        *)
            echo "Invalid choice. Please try again."
            ;;
    esac

done
