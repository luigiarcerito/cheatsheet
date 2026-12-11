#!/bin/bash

# All-in-one performance check

clear

echo ""
echo "=== CPU ==="
mpstat 1 1

echo ""
echo -e "\n=== Memory ==="
free -h

echo ""
echo -e "\n=== Disk ==="
df -h

echo ""
echo -e "\n=== Load ==="
uptime

echo ""
echo -e "\n=== Top Processes ==="
ps aux --sort=-%cpu | head -6