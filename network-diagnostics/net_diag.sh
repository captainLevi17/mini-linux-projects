#!/bin/bash

TITLE="MLSG's Network Diagnostics Toolkit"
CYAN='\033[1;36m'
BLUE='\033[1;34m'
RED='\033[0;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

DNS_DOMAIN=("debian.org" "google.com")

print_banner() {
    echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
    printf "${CYAN}║${BLUE} %-58s ${CYAN}   ║${NC}\n" "$TITLE"
    echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

show_interfaces_and_routes() {
    echo -e "${BLUE}[ IP Addresses & Default Route ]${NC}"
    ip -br addr
    echo ""
    echo -e "${BLUE}[ Routing Table ]${NC}"
    ip route
    echo ""
}

test_reachability_and_dns() {
    read -a TARGET_HOST -p "Enter IP addresses to test with (space-separated)[1.1.1.1]: "
    TARGET_HOST="${TARGET_HOST:-1.1.1.1}"
    echo "Count: ${#TARGET_HOST[@]}"
    echo -e "${BLUE}[ Connectivity Check ] ${NC}"
    for host in "${TARGET_HOST[@]}"; do
    	if ping -c 3 -W 2 "$host" >/dev/null 2>&1; then
        	echo -e "  ${GREEN}[ OK ] Reachable ($host)${NC}"
    	else
        	echo -e "  ${RED}[ FAIL ] Unreachable ($TARGET_HOST)${NC}"
		echo -e "  ${RED} Make sure to separate IPs with spaces ONLY ${NC}"
    	fi
    done
    echo ""

    echo -e "${BLUE}[ DNS Resolution Check: $DNS_DOMAIN ]${NC}"
    for domain in "${DNS_DOMAIN[@]}"; do
    	if getent hosts "$domain" | sed 's/^/  /' | grep -q .; then
        	echo -e "  ${GREEN}[ OK ] Resolved $domain${NC}"
    	else
        	echo -e "  ${RED}[ FAIL ] Could not resolve $DNS_DOMAIN${NC}"
    	fi
    done
    echo ""
}

show_listening_sockets() {
    echo -e "${BLUE}[ Listening TCP/UDP Sockets ]${NC}"
    ss -tulnp 2>/dev/null | sed 's/^/  /'
    echo ""
}

print_banner

echo -e "${CYAN}Select network diagnostic option:${NC}"
echo "  1) Show Interfaces & Routes"
echo "  2) Test Connectivity & DNS Resolution"
echo "  3) Show Listening Sockets"
echo "  4) Run Full Network Check"
echo "  5) Exit"
echo ""
read -p "Enter your choice [1-5]: " choice
echo ""

case "$choice" in
    1)
        show_interfaces_and_routes
        ;;
    2)
        test_reachability_and_dns
        ;;
    3)
        show_listening_sockets
        ;;
    4)
        show_interfaces_and_routes
        test_reachability_and_dns
        show_listening_sockets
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
