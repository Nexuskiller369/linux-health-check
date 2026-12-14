#!/bin/bash
exec > health_report.txt 2>&1

echo "================================"
echo "       LINUX HEALTH CHECK"
echo "================================"

echo "Date: $(date)"
echo "User: $(whoami)"
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"
echo ""
echo "---------- CPU ----------"
top -bn1 | grep "Cpu(s)"

echo ""
echo "---------- MEMORY ----------"
free -h

echo ""
echo "---------- DISK ----------"
df -h /
echo ""
echo "---------- TOP 5 RUNNING PROCESSES ----------"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
