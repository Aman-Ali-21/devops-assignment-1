#!/bin/bash
# sys_report.sh: print a short system report

HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "===== System Report ====="
echo "Hostname: $HOST"
echo "Date:     $TODAY"
echo "User:     $(whoami)"
echo "Disk usage of /:"
df -h /
