#!/bin/bash
LOG_FILE="$HOME/linux-monitor/logs/health-report.log"
exec > >(tee -a "$LOG_FILE") 2>&1

echo "Report genereted on: $(date)" 
echo "LINUX SYSTEM HEALTH REPORT"
echo "DISK USAGE"
df -h
echo ""
echo "MEMORY MONITOR"
free -h

echo ""
echo "SYSTEM UPTIME"
uptime

echo ""
echo "CPU INFORMATION"
top -bn1 | head -5 

echo ""
echo "TOP CPU CONSUMING PROCESS"
ps aux --sort=-%cpu | head -6


echo ""
echo "TOP MEMORY CONSUMING PROCESS"
ps aux --sort=-%mem | head -6


