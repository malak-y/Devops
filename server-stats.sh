#!/bin/bash
# server-stats.sh - Basic Server Performance Stats

echo "------ CPU Usage ------"
mpstat 1 1 | awk '/Average:/ {print 100 - $12 "% used"}'

echo ""
echo "------ Memory Usage ------"
free -h | awk '/Mem:/ {printf "Used: %s / %s (%.2f%%)\n", $3, $2, ($3/$2)*100}'

echo ""
echo "------ Disk Usage ------"
df -h --total | awk '/total/ {printf "Used: %s / %s (%s used)\n", $3, $2, $5}'

echo ""
echo "------ Top 5 Processes by CPU ------"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo ""
echo "------ Top 5 Processes by Memory ------"
ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -n 6
