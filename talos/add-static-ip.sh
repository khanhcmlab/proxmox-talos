#!/bin/bash

# Script to configure static IP addresses from parameters
# Usage: ./add-static-ip.sh <ip-address>

# Check if minimum required parameters are provided
if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <ip-address>"
    echo "Example: $0 192.168.1.50/24"
    exit 1
fi

IP_ADDRESS="$1"

# Validate IP address format (basic check)
if ! echo "$IP_ADDRESS" | grep -qE '^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}/[0-9]{1,2}$'; then
    echo "Error: Invalid IP address format. Expected format: xxx.xxx.xxx.xxx/xx"
    exit 1
fi

echo "Static IP configuration:"
echo "  IP Address: $IP_ADDRESS"

# Add your logic here to use these IP parameters
