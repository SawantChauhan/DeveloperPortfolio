#!/bin/bash
# Author: Sawant Chauhan

NAME="Sawant Chauhan"
ROLL_NO="2601010197"

echo "=========================================="
echo "Name: $NAME | Roll No: $ROLL_NO | Date: $(date)"
echo "=========================================="

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(nproc)
echo "CPU Model: $CPU_MODEL"
echo "CPU Cores: $CPU_CORES"

read -r TOTAL_MEM USED_MEM <<< "$(free -h | awk '/^Mem:/ {print $2, $3}')"
echo "Memory: $USED_MEM used / $TOTAL_MEM total"

echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 4

echo "=========================================="
echo "Report generated successfully."