#!/bin/bash
# Author: Priyanshu Kumar Das
# Purpose: Display system information report

echo "========================================"
echo "       SYSTEM INFORMATION REPORT"
echo "========================================"

echo "Name: Priyanshu Kumar Das"
echo "Roll Number: Not provided"
echo "Date: $(date)"
echo ""

echo "CPU INFORMATION"
echo "CPU Model: $(lscpu | grep 'Model name' | head -1 | cut -d: -f2)"
echo "Physical CPU Cores: $(lscpu -p=CORE,SOCKET | grep -v '^#' | sort -u | wc -l)"
echo ""

echo "MEMORY INFORMATION"
free -h | awk '/^Mem:/ {print "Total Memory: " $2 "\nUsed Memory: " $3}'
echo ""

echo "TOP 3 PROCESSES BY CPU USAGE"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4
echo ""

echo "========================================"
echo "Report generated successfully."
echo "========================================"
