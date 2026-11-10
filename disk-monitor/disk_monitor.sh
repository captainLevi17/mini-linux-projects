#!/bin/bash

TITLE="MLSG's Disk Usage Report"
CYAN='\033[1;36m'
BLUE='\033[1;34m'
RED='\033[0;31m'
GREEN='\033[1;32m'
NC='\033[0m'

echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
printf "${CYAN}║${BLUE} %-58s ${CYAN}  ║${NC}\n" "$TITLE"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
sleep 0.5s

# Define the warning threshold percentage
THRESHOLD=80

# Get current usage percentage of the root partition
CURRENT_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Checking disk space on root partition (/)..."
sleep 0.5s
echo "Checking Usage: ${CURRENT_USAGE}% (Threshold: ${THRESHOLD}%)"
sleep 1s

# Compare current usage against threshold using numeric operators (-gt)

if [ "$CURRENT_USAGE" -gt "$THRESHOLD" ]
then
	echo "WARNING: Disk space is running low! Usage is at ${CURRENT_USAGE}%."
else
	echo "STATUS: Disk space is normal."
fi

