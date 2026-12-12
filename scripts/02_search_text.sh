#!/bin/bash

# Searching and Text Processing Project

PROJECT_DIR="$HOME/OS_Project"
DOCUMENTS="$PROJECT_DIR/documents"
REPORT="$PROJECT_DIR/reports/search_report.txt"
SAMPLE="$DOCUMENTS/sample_text.txt"

echo "===== SEARCHING AND TEXT PROCESSING ====="

# Create sample text file
cat > "$SAMPLE" << EOF
Linux is an operating system.
Ubuntu is based on Linux.
Linux supports multiple users.
Bash is used in Linux.
Ubuntu is a Linux distribution.
Programming is interesting.
Linux is powerful.
EOF

# 1. Find files by extension
echo "===== FIND TXT FILES ====="
find "$PROJECT_DIR" -type f -name "*.txt"

# 2. Search for a word using grep
echo "===== SEARCH WORD LINUX ====="
grep -in "Linux" "$SAMPLE"

# 3. Display first lines
echo "===== HEAD ====="
head -n 3 "$SAMPLE"

# 4. Display last lines
echo "===== TAIL ====="
tail -n 3 "$SAMPLE"

# 5. Sort lines
echo "===== SORT ====="
sort "$SAMPLE"

# 6. Count repeated lines
echo "===== UNIQ ====="
sort "$SAMPLE" | uniq -c

# 7. Count lines, words and characters
echo "===== WC ====="
wc "$SAMPLE"

# Save results in report file
{
    echo "SEARCHING AND TEXT PROCESSING REPORT"
    echo "===================================="

    echo "1. Find TXT files:"
    find "$PROJECT_DIR" -type f -name "*.txt"

    echo "2. Grep results:"
    grep -in "Linux" "$SAMPLE"

    echo "3. First three lines:"
    head -n 3 "$SAMPLE"

    echo "4. Last three lines:"
    tail -n 3 "$SAMPLE"

    echo "5. Sorted lines:"
    sort "$SAMPLE"

    echo "6. Unique lines:"
    sort "$SAMPLE" | uniq -c

    echo "7. Word count:"
    wc "$SAMPLE"

} > "$REPORT"

echo "===== REPORT SAVED SUCCESSFULLY ====="
echo "Report location: $REPORT"

echo "===== TASK COMPLETED ====="
