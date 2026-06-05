#!/bin/bash

LOG_FILE="./server_health.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "===================================" >> "$LOG_FILE"
echo "SERVER HEALTH REPORT - $DATE" >> "$LOG_FILE"
echo "===================================" >> "$LOG_FILE"

echo -e "\n[DISK USAGE]" >> "$LOG_FILE"
df -h >> "$LOG_FILE"

echo -e "\n[MEMORY USAGE]" >> "$LOG_FILE"
free -h >> "$LOG_FILE"

echo -e "\n[CPU LOAD]" >> "$LOG_FILE"
uptime >> "$LOG_FILE"

echo -e "\n[RUNNING SERVICES]" >> "$LOG_FILE"

SERVICES=("ssh" "nginx" "mysql")

for service in "${SERVICES[@]}"
do
    if systemctl is-active --quiet "$service"; then
        echo "$service : RUNNING" >> "$LOG_FILE"
    else
        echo "$service : NOT RUNNING" >> "$LOG_FILE"
    fi
done

echo -e "\n[TOP 5 MEMORY CONSUMING PROCESSES]" >> "$LOG_FILE"
ps aux --sort=-%mem | head -6 >> "$LOG_FILE"

echo -e "\n[TOP 5 CPU CONSUMING PROCESSES]" >> "$LOG_FILE"
ps aux --sort=-%cpu | head -6 >> "$LOG_FILE"

echo -e "\nHealth check completed.\n" >> "$LOG_FILE"

echo "Report generated: $LOG_FILE"