#!/bin/bash
# Author: Priyam (2601420028)

echo "========================================"
echo "Name: Priyam | Roll No: 2601420028 | Date: $(date)"
echo "========================================"
echo "CPU Info:"
lscpu | grep -E "Model name|CPU\(s\):"
echo "----------------------------------------"
echo "Memory Usage:"
free -h | awk '/^Mem:/ {print "Total: " $2 ", Used: " $3}'
echo "----------------------------------------"
echo "Top 3 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo "========================================"
echo "Report generated successfully."
