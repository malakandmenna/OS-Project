#!/bin/bash

# Permissions and User/Group Management

PROJECT_DIR="$HOME/OS_Project"
TEST_DIR="$PROJECT_DIR/documents/permissions_test"

echo "===== PERMISSIONS AND USER MANAGEMENT ====="

# 1. Create test directory
mkdir -p "$TEST_DIR"

# 2. Create test files
touch "$TEST_DIR/file1.txt"
touch "$TEST_DIR/file2.txt"

echo "Sample content for permissions test" > "$TEST_DIR/file1.txt"

echo "Test files created successfully."

# 3. Display current permissions
echo "===== ORIGINAL PERMISSIONS ====="
ls -l "$TEST_DIR"

# 4. Change file permissions
chmod 640 "$TEST_DIR/file1.txt"

echo "===== AFTER CHMOD 640 ====="
ls -l "$TEST_DIR/file1.txt"

# 5. Change directory permissions
chmod 750 "$TEST_DIR"

echo "===== DIRECTORY PERMISSIONS ====="
ls -ld "$TEST_DIR"

# 6. Display user information
echo "===== CURRENT USER ====="
whoami

echo "===== USER ID AND GROUPS ====="
id

echo "===== GROUP INFORMATION ====="
groups

# 7. Display user account information
echo "===== USER ACCOUNT DETAILS ====="
getent passwd "$USER"

# 8. Display primary group information
echo "===== PRIMARY GROUP DETAILS ====="
getent group "$(id -gn)"

# 9. Display final permissions
echo "===== FINAL FILE PERMISSIONS ====="
stat "$TEST_DIR/file1.txt"

echo "===== TASK COMPLETED ====="
