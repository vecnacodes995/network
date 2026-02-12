#!/bin/bash
host="192.168.1.1"
for port in {20..1024}; do
    nc -z -w1 $host $port &> /dev/null
    if [ $? -eq 0 ]; then
        echo "Port $port is open on $host"
    fi
done
