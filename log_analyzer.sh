#!/usr/bin/env bash

# ==========================
# Variables
# ==========================

LOG_FILE=$1

TOTAL_LINES=0
ERROR_COUNT=0
WARNING_COUNT=0
INFO_COUNT=0

# ==========================
# Functions
# ==========================

check_file() {
    if [ ! -f "$LOG_FILE" ]
    then
        echo "ERROR: File not found"
        exit 1
    fi
}

count_entries() {
    TOTAL_LINES=$(wc -l < "$LOG_FILE")

    ERROR_COUNT=$(grep -c ERROR "$LOG_FILE")

    WARNING_COUNT=$(grep -c WARNING "$LOG_FILE")

    INFO_COUNT=$(grep -c INFO "$LOG_FILE")
}

generate_error_report() {
    grep ERROR "$LOG_FILE" > reports/errors.log
}

generate_summary_report() {
    echo "Log Analysis Report" > reports/summary.txt
    echo "-------------------" >> reports/summary.txt
    echo "Total Entries: $TOTAL_LINES" >> reports/summary.txt
    echo "Errors: $ERROR_COUNT" >> reports/summary.txt
    echo "Warnings: $WARNING_COUNT" >> reports/summary.txt
    echo "Info: $INFO_COUNT" >> reports/summary.txt
}

display_summary() {
    echo ""
    echo "Analysis Complete"
    echo ""
    echo "Total Entries: $TOTAL_LINES"
    echo "Errors: $ERROR_COUNT"
    echo "Warnings: $WARNING_COUNT"
    echo "Info: $INFO_COUNT"
    echo ""
    echo "Reports generated:"
    echo "reports/errors.log"
    echo "reports/summary.txt"
}

# ==========================
# Main Program
# ==========================

check_file

count_entries

generate_error_report

generate_summary_report

display_summary

exit 0
