#!/bin/bash
source /etc/os-release

echo "---System Report: $(hostname) ======"

echo "Date: $(date)"
echo "User: $(whoami)"
echo "UpTime:   $(uptime -p)"
echo "OS: $PRETTY_NAME"   #uname -a => using for Kernel not name of machine
echo "IP: $(hostname -I)"  # $(ip route show | grep -i default | awk '{ print $3}')
echo "CPU Core: $(nproc)"
