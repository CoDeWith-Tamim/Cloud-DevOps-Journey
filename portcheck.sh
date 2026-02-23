#!/bin/bash

echo "=== Port Checker ==="

PORTS=(22 80 443 3306 3389)
HOST="google.com"

for PORT in "${PORTS[@]}"; do
    if nc -zw1 $HOST $PORT 2>/dev/null; then
        echo "Port $PORT: OPEN"
    else
        echo "Port $PORT: CLOSED"
    fi
done
