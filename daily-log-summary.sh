#!/bin/bash

# Daily Log Summary

clear
echo "=== System Log Summary ==="

echo ""
echo "Date: $(date)"

echo ""
echo "Errors today:"
journalctl --since today -p err --no-pager | wc -l\

echo ""
echo "Top Error Messages:"
journalctl --since today -p err --no-pager | tail -20

#echo ""
#echo "Failed Login Attempts:"
#sudo grep "Failed Password" /var/log/auth.log | wc -l

echo ""