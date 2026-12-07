#!/bin/bash

TITLE="MLSG's Log Analyzer"
CYAN='\033[1;36m'
BLUE='\033[1;34m'
RED='\033[0;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

SINCE_WINDOW="${SINCE_WINDOW:-24 hours ago}"
ALERT_THRESHOLD="${ALERT_THRESHOLD:-10}"

print_banner() {
    echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
    printf "${CYAN}║${BLUE} %-58s ${CYAN}   ║${NC}\n" "$TITLE"
    echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

scan_errors() {
    echo -e "${BLUE}[ System Errors & Above (since: $SINCE_WINDOW) ]${NC}"

    if ! command -v journalctl >/dev/null 2>&1; then
        echo -e "${YELLOW}  journalctl not available on this system.${NC}"
        echo ""
        return 1
    fi

    local err_output err_count
    err_output=$(journalctl -p err --since "$SINCE_WINDOW"  2>/dev/null)
    err_count=$( echo "$err_output" | grep -c .)

    echo "  Error/critical entries found: $err_count (Alert threshold: $ALERT_THRESHOLD)"
    if [ "$err_count" -ge "$ALERT_THRESHOLD" ]; then
        echo -e "  ${RED}[ ALERT ] Error count ($err_count) reached or exceeded threshold ($ALERT_THRESHOLD)!${NC}"
    else
        echo -e "  ${GREEN}[ OK ] Error count is below alert threshold.${NC}"
    fi

    echo ""
    echo -e "  ${CYAN}Most recent entries (up to 10):${NC}"
    if [ "$err_count" -gt 0 ]; then
	echo "$err_output" | tail -n 10
    else
        echo "    No error or critical entries in this window."
    fi
    echo ""
}

scan_auth_events() {
    echo -e "${BLUE}[ Authentication & Privilege Events ]${NC}"

    local auth_file=""
    if [ -r /var/log/auth.log ]; then
        auth_file="/var/log/auth.log"
    elif [ -r /var/log/secure ]; then
        auth_file="/var/log/secure"
    fi

    if [ -n "$auth_file" ]; then
        echo "  Source: $auth_file"
        grep -Ei "(failed|failure|invalid user|sudo|authentication error)" "$auth_file" 2>/dev/null | tail -n 12 || echo "    No matching entries found."
    elif command -v journalctl >/dev/null 2>&1; then
        echo "  Source: journalctl (auth/sudo/sshd)"
        journalctl --since "$SINCE_WINDOW" --no-pager 2>/dev/null | grep -Ei "(sshd|sudo|authentication failure|failed password)" | tail -n 12 | sed 's/^/    /' || echo "    No matching entries found."
    else
        echo -e "${YELLOW}  No readable auth log file or journalctl found.${NC}"
    fi
    echo ""
}

summarize_top_units() {
    echo -e "${BLUE}[ Top Error/Warning Sources (since: $SINCE_WINDOW) ]${NC}"

    if ! command -v journalctl >/dev/null 2>&1; then
        echo -e "${YELLOW}  journalctl not available.${NC}"
        echo ""
        return 1
    fi

journalctl -p warning --since "$SINCE_WINDOW" --no-pager -o short 2>/dev/null \
    | awk '{print $5}' \
    | cut -d'[' -f1 \
    | tr -d ':' \
    | sort \
    | uniq -c \
    | sort -rn \
    | head -n 8 \
    | sed 's/^/  /'

}

print_banner

echo -e "${CYAN}Select log analysis option:${NC}"
echo "  1) Scan Errors & Threshold Alert (journalctl)"
echo "  2) Inspect Authentication & Sudo Events"
echo "  3) Top Warning/Error Units Summary"
echo "  4) Run Full Log Audit"
echo "  5) Exit"
echo ""
read -p "Enter your choice [1-5]: " choice
echo ""

case "$choice" in
    1)
        scan_errors
        ;;
    2)
        scan_auth_events
        ;;
    3)
        summarize_top_units
        ;;
    4)
        scan_errors
        scan_auth_events
        summarize_top_units
        ;;
    5)
        echo "Exiting."
        exit 0
        ;;
    *)
        echo -e "${RED}Invalid selection. Exiting.${NC}"
        exit 1
        ;;
esac

