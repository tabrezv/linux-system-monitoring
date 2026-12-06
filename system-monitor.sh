#!/bin/bash

echo "=================================="
echo "       SYSTEM MONITORING"
echo "=================================="

# Hostname
echo "Hostname: $(hostname)"

# Date
echo "Date: $(date)"

echo "----------------------------------"

# CPU Monitoring
echo "CPU Monitoring:"

CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk -F',' '{print $4}' | awk '{print $1}')
CPU_USAGE=$(awk "BEGIN {print 100 - $CPU_IDLE}")

echo "CPU Usage: $CPU_USAGE%"

if awk "BEGIN {exit !($CPU_USAGE > 80)}"; then
    echo "WARNING: High CPU Usage!"
else
    echo "CPU Status: HEALTHY"
fi

echo "----------------------------------"

# RAM Monitoring
echo "RAM Monitoring:"

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.2f", $3/$2 * 100}')

echo "RAM Usage: $MEMORY_USAGE%"

if awk "BEGIN {exit !($MEMORY_USAGE > 80)}"; then
    echo "WARNING: High RAM Usage!"
else
    echo "RAM Status: HEALTHY"
fi

echo "----------------------------------"

# Disk Monitoring
echo "Disk Monitoring:"

DISK_USAGE=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Disk Usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -gt 80 ]; then
    echo "WARNING: High Disk Usage!"
else
    echo "Disk Status: HEALTHY"
fi

echo "----------------------------------"

# System Uptime
echo "System Uptime:"
uptime

echo "----------------------------------"

# Top 5 CPU-consuming processes
echo "Top 5 CPU-consuming processes:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6

echo "=================================="
echo "Monitoring Completed!"
echo "=================================="
#Jenkins Github integration test
