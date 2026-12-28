#!/bin/bash

# Threshold Configuration
CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

echo "================================"
echo "      SYSTEM HEALTH REPORT"
echo "================================"

# CPU Usage
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')

# Memory Usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

# Disk Usage
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

# Running Process Count
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "CPU Usage: ${CPU_USAGE}%"
echo "Memory Usage: ${MEMORY_USAGE}%"
echo "Disk Usage: ${DISK_USAGE}%"
echo "Running Processes: ${PROCESS_COUNT}"

echo "================================"
echo "         HEALTH ALERTS"
echo "================================"

# CPU Alert
if awk "BEGIN {exit !($CPU_USAGE > $CPU_THRESHOLD)}"; then
    echo "WARNING: High CPU Usage!"
else
    echo "CPU Status: Normal"
fi

# Memory Alert
if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
    echo "WARNING: High Memory Usage!"
else
    echo "Memory Status: Normal"
fi

# Disk Alert
if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "WARNING: High Disk Usage!"
else
    echo "Disk Status: Normal"
fi

echo "================================"
echo "       MONITORING COMPLETE"
echo "================================"