#!/bin/bash

echo "=== server health check ==="
echo "checking system status..."


DISK=$(df -h /| awk 'NR==2{print $5}' |sed 's/%//')
echo "Disk usage:$DISK%"

if [ $DISK -gt 80 ]; then
echo "WARNING:Disk usage is high!"

else 
echo "OK :Disk usage is normal!"
fi

MEM_FREE=$(free -m |awk 'NR==2{print $4}')
echo "Free Memory: ${MEM_FREE}MB"

if [ $MEM_FREE -lt 100 ] ;then
echo "WARNING: Low Memory!"

else
echo "OK:Memory is sufficient"
fi

echo "Check complete:$(date)"
