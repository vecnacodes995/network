#!/bin/bash
# Simple ping sweep
network="192.168.1"
for i in {1..254}; do
    ping -c 1 -W 1 $network.$i &> /dev/null
    if [ $? -eq 0 ]; then
        echo "$network.$i is up"
    fi
done
