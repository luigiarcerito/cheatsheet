#!/bin/bash

# System Monitoring Script

while true; do
    clear
    echo "=== System Monitor ==="

    echo ""
    echo "Time: $(date)"

    echo ""
    echo "CPU Usage:"
    top -bn1 | grep "Cpu(s)" | awk '{print $2 "%"}'

    echo ""
    echo "Memory Usage:"
    free -h --si | awk '/^Mem:/ {print $1 ": " $5}'

    sleep 5
done