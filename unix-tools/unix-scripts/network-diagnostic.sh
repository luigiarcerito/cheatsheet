#!/bin/bash

# Network Diagnostic

clear
echo "=== System Log Summary ==="

echo ""
echo "=== Network Interfaces ==="
ip addr show

echo ""
echo -e "\n=== Default Gateway ==="
ip route | grep default

echo ""
echo -e "\n=== DNS Configuration ==="
cat /etc/resolv.conf

echo ""
echo -e "\n=== Testing Connectivity ==="
ping -c 3 8.8.8.8

echo ""
echo -e "\n=== Testing DNS ==="
nslookup google.com

echo ""
echo -e "\n=== Listening Ports ==="
ss -tunlp | grep LISTEN

echo ""
echo -e "\n=== Active Connections ==="
ss -tun | grep ESTAB | wc -l

echo ""
