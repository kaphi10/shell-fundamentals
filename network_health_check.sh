

#!/bin/bash

# ==========================================================
# Network Health Check Script
# File: network_health_check.sh
# Description:
# Checks server info, network info, internet connectivity,
# DNS resolution, website availability, and saves results
# into network_report.txt
# ==========================================================

REPORT_FILE="network_report.txt"

# Clear old report file
> "$REPORT_FILE"

# Function to print to terminal and save to report file
print_report() {
    echo "$1" | tee -a "$REPORT_FILE"
}

# Detect Operating System
OS_TYPE=$(uname -s)

print_report "=========================================="
print_report "        NETWORK HEALTH CHECK REPORT"
print_report "=========================================="
print_report ""

# 1. Display Server Information
print_report "1. SERVER INFORMATION"
print_report "----------------------"
print_report "Hostname      : $(hostname)"
print_report "Current User  : $(whoami)"
print_report "Date and Time : $(date)"
print_report ""

# 2. Display Network Information
print_report "2. NETWORK INFORMATION"
print_report "-----------------------"

if [[ "$OS_TYPE" == MINGW* || "$OS_TYPE" == MSYS* || "$OS_TYPE" == CYGWIN* ]]; then
    # Windows Git Bash

    IP_ADDRESS=$(ipconfig | grep -i "IPv4" | head -n 1 | awk -F: '{print $2}' | xargs)
    DEFAULT_GATEWAY=$(ipconfig | grep -i "Default Gateway" | grep -E "[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" | head -n 1 | awk -F: '{print $2}' | xargs)
    DNS_SERVER=$(ipconfig /all | grep -i "DNS Servers" | head -n 1 | awk -F: '{print $2}' | xargs)

else
    # Linux

    IP_ADDRESS=$(hostname -I 2>/dev/null | awk '{print $1}')
    DEFAULT_GATEWAY=$(ip route 2>/dev/null | grep default | awk '{print $3}' | head -n 1)
    DNS_SERVER=$(grep "nameserver" /etc/resolv.conf 2>/dev/null | awk '{print $2}' | head -n 1)
fi

print_report "IP Address      : ${IP_ADDRESS:-Not Found}"
print_report "Default Gateway : ${DEFAULT_GATEWAY:-Not Found}"
print_report "DNS Server      : ${DNS_SERVER:-Not Found}"
print_report ""

# 3. Check Internet Connectivity
print_report "3. INTERNET CONNECTIVITY"
print_report "-------------------------"

if [[ "$OS_TYPE" == MINGW* || "$OS_TYPE" == MSYS* || "$OS_TYPE" == CYGWIN* ]]; then
    ping -n 2 8.8.8.8 > /dev/null 2>&1
else
    ping -c 2 8.8.8.8 > /dev/null 2>&1
fi

if [ $? -eq 0 ]; then
    print_report "Internet Connectivity: UP"
else
    print_report "Internet Connectivity: DOWN"
fi

print_report ""

# 4. Check DNS Resolution
print_report "4. DNS RESOLUTION"
print_report "------------------"

if command -v nslookup > /dev/null 2>&1; then
    nslookup google.com > /dev/null 2>&1
elif command -v host > /dev/null 2>&1; then
    host google.com > /dev/null 2>&1
else
    ping google.com > /dev/null 2>&1
fi

if [ $? -eq 0 ]; then
    print_report "DNS Resolution: WORKING"
else
    print_report "DNS Resolution: FAILED"
fi

print_report ""

# 5. Check Website Availability
print_report "5. WEBSITE AVAILABILITY"
print_report "------------------------"

WEBSITES=("google.com" "github.com" "amazon.com")

for website in "${WEBSITES[@]}"
do
    if [[ "$OS_TYPE" == MINGW* || "$OS_TYPE" == MSYS* || "$OS_TYPE" == CYGWIN* ]]; then
        ping -n 2 "$website" > /dev/null 2>&1
    else
        ping -c 2 "$website" > /dev/null 2>&1
    fi

    if [ $? -eq 0 ]; then
        print_report "$website : UP"
    else
        print_report "$website : DOWN"
    fi
done

print_report ""
print_report "=========================================="
print_report "Report generated successfully."
print_report "Saved as: $REPORT_FILE"
print_report "=========================================="