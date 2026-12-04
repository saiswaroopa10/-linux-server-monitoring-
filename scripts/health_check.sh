#!/bin/bash

# Log file location

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="$SCRIPT_DIR/../logs/health_check.log"

# Initial server status

STATUS="HEALTHY"

# Function to display server information
show_server() {
    echo "Server Name:"
    hostname
}

# Display output on terminal and save it to log file
exec > >(tee -a "$LOG_FILE") 2>&1

echo "================================"
echo "      SERVER HEALTH CHECK"
echo "================================"

echo "Report Generated: $(date)"

echo "Current User:"
whoami

show_server

echo "Current Date:"
date

# CPU Monitoring
echo "CPU and Load Information:"
uptime

echo "CPU Load Check:"

LOAD_AVERAGE=$(awk '{print $1}' /proc/loadavg)
CPU_COUNT=$(nproc)
CPU_THRESHOLD=$(awk -v cpu="$CPU_COUNT" 'BEGIN {printf "%.1f", cpu * 0.80}')
echo "Current 1-minute load average: $LOAD_AVERAGE"

echo "Available CPU processing units: $CPU_COUNT"
echo "CPU load warning threshold: $CPU_THRESHOLD"

if awk -v current_load="$LOAD_AVERAGE" -v threshold="$CPU_THRESHOLD" 'BEGIN {exit !(current_load >= threshold)}'
then
    echo "WARNING: CPU load is high!"
    STATUS="WARNING"
else
    echo "CPU load is normal."
fi

# Memory Monitoring
echo "Memory Usage:"
free -h

echo "Memory Usage Warning:"

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", (($2-$7)/$2)*100}')

echo "Current memory usage: $MEMORY_USAGE%"

if [ "$MEMORY_USAGE" -ge 80 ]
then
    echo "WARNING: Memory usage is above 80%!"
    STATUS="WARNING"
else
    echo "Memory usage is normal."
fi

# Disk Monitoring
# Disk Monitoring Function
check_disk() {
    echo "Disk Usage:"
    df -h /

    echo "Disk Usage Warning:"

    DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

    echo "Current disk usage: $DISK_USAGE%"

    if [ "$DISK_USAGE" -ge 80 ]
    then
        echo "WARNING: Disk usage is above 80%!"
        STATUS="WARNING"
    else
        echo "Disk usage is normal."
    fi
}

check_disk

# Overall Server Status
echo "================================"
echo "       OVERALL SERVER STATUS"
echo "================================"

if [ "$STATUS" = "HEALTHY" ]
then
    echo "SERVER STATUS: HEALTHY"
else
    echo "SERVER STATUS: WARNING"
fi

echo "================================"
echo "       HEALTH CHECK COMPLETED"
echo "================================"
# Check whether hostname command is successful
if hostname > /dev/null 2>&1
then
    echo "Hostname check: SUCCESS"
else
    echo "Hostname check: FAILED"
fi
