#!/bin/bash
# Author: Netra Gupta
# Purpose: System information report

echo "System Information Report"
echo "Author: Netra Gupta"
echo "Roll Number: 2601410051"
echo "Date: $(date)"
echo "CPU Information:"
lscpu | grep -E 'Model name|CPU\(s\)' | head -2
echo "Memory Information:"
free -h
echo "Top 3 CPU Processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4
echo "Report generated successfully."
