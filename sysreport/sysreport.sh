#!/bin/bash

TITLE="MLSG's System Report"
CYAN='\033[1;36m'
BLUE='\033[1;34m'
RED='\033[0;31m'
GREEN='\033[1;32m'
NC='\033[0m'

echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
printf "${CYAN}║${BLUE} %-58s ${CYAN}  ║${NC}\n" "$TITLE"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
sleep 0.5s

echo -e "${GREEN}Generated on:${NC} $(date)"
echo -e "${BLUE} ======= System Information Report ======= ${NC}"
echo -e "${GREEN}Hostname:${NC} $(hostname)"
echo -e "${GREEN}Kernel:${NC} $(uname -r)"
echo -e "${GREEN}Distribution:${NC} $(grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f 2)"
echo -e "${GREEN}Uptime:${NC} $(uptime -p)"
echo -e "${BLUE} =======  Memory Usage ======= ${NC}"
free -h
echo -e "${BLUE} =======  Disk Usage  ======= ${NC}"
df -h
