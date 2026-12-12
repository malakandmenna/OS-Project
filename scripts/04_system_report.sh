#!/bin/bash

# System Information Report

PROJECT_DIR="$HOME/OS_Project"
REPORT="$PROJECT_DIR/reports/system_report.txt"

echo "===== SYSTEM INFORMATION REPORT ====="

# Save system information into report
{
    echo "===================================="
    echo "       SYSTEM INFORMATION REPORT"
    echo "===================================="

    echo ""
    echo "1. CURRENT USER"
    whoami

    echo ""
    echo "2. CURRENT DATE AND TIME"
    date

    echo ""
    echo "3. HOSTNAME"
    hostname

    echo ""
    echo "4. CURRENT DIRECTORY"
    pwd

    echo ""
    echo "5. DISK SPACE INFORMATION"
    df -h

    echo ""
    echo "6. MEMORY INFORMATION"
    free -h

    echo ""
    echo "7. RUNNING PROCESSES"
    ps

    echo ""
    echo "===================================="
    echo "         REPORT COMPLETED"
    echo "===================================="

} > "$REPORT"

echo "System report created successfully!"
echo "Report saved at: $REPORT"

echo "===== TASK COMPLETED ====="
