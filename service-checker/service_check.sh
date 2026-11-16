#!/bin/bash

TITLE="MLSG's Common Service Checker"
CYAN='\033[1;36m'
BLUE='\033[1;34m'
RED='\033[0;31m'
GREEN='\033[1;32m'
NC='\033[0m'
NETWORKING=("NetworkManager" "networking")
REMOTE=("ssh" "sshd")
FIREWALL=("ufw" "firewalld")
WEB=("apache2" "httpd" "nginx")
SCHEDULING=("cron" "crond")
DATABASE=("postgresql" "mariadb" "mysql" "mysqld")
TIMESYNC=("chrony" "systemd-timesyncd")
DNS=("systemd-resolved" "bind9" "named")
FILESHARE=("smbd" "nfs-server" "nfs-kernel-server" "autofs")
VIRTUALIZATION=("libvirtd" "podman" "docker")

# Function to check any service array
check_services() {
        local category_name="$1"
        shift
        local services=("$@")

        echo -e "${BLUE} $category_name: ${NC}"
        for service in "${services[@]}"; do
        # Check if the service is active quietly
                if systemctl is-active --quiet "$service"; then
                        echo -e "[ ${GREEN}ACTIVE${NC} ] Service '$service' is running normally."
                elif ! systemctl list-unit-files --full --all | grep -Fq "${service}.service"; then
                        echo -e "[ ${CYAN} NOT INSTALLED ${NC} ] '$service' is not in the system"
                else
                        echo -e "[ ${RED}DOWN  ${NC} ] Service '$service' is NOT running!"
                fi
        done
}

echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
printf "${CYAN}║${BLUE} %-58s ${CYAN}  ║${NC}\n" "$TITLE"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
sleep 0.5s

# Interactive Menu
echo -e "${BLUE}Select audit scope:${NC}"
echo "  1) Networking (NetworkManager, networking)"
echo "  2) Remote Access (ssh, sshd)"
echo "  3) Firewall (ufw, firewalld)"
echo "  4) Web Servers (nginx, apache2, httpd)"
echo "  5) Databases (postgresql, mariadb, mysqld)"
echo "  6) Scheduling (cron, crond)"
echo "  7) Time Synchronization (chrony, systemd-timesyncd)"
echo "  8) DNS (systemd-resolved, bind9, named)"
echo "  9) Storage & File Sharing (smbd, nfs-server, nfs-kernel-server, autofs)"
echo "  10) Container & Virtualization (docker, podman, libvirtd)"
echo " 11) Run ALL categories"
echo " 12) EXIT"

read -p "Enter your choice [1-12]: " choice
echo ""

# Execute based on user input using a case statement
case "$choice" in
    1)
        check_services "Networking" "${NETWORKING[@]}"
        ;;
    2)
        check_services "Remote Access" "${REMOTE[@]}"
        ;;
    3)
        check_services "Firewall" "${FIREWALL[@]}"
        ;;
    4)
        check_services "Web Servers" "${WEB[@]}"
        ;;
    5)
        check_services "Scheduling" "${SCHEDULING[@]}"
        ;;
    6)
        check_services "Databases" "${DATABASE[@]}"
        ;;
    7)
        check_services "Time Synchronization" "${TIMESYNC[@]}"
        ;;
    8)
        check_services "DNS" "${DNS[@]}"
        ;;
    9)
        check_services "Storage & File Sharing" "${FILESHARE[@]}"
        ;;
    10)
        check_services "Container & Virtualization" "${VIRTUALIZATION[@]}"
        ;;

    11)
        check_services "Networking" "${NETWORKING[@]}"
        check_services "Remote Access" "${REMOTE[@]}"
	check_services "Firewall" "${FIREWALL[@]}"
        check_services "Web Servers" "${WEB[@]}"
	check_services "Scheduling" "${SCHEDULING[@]}"
        check_services "Databases" "${DATABASES[@]}"
	check_services "Time Synchronization" "${TIMESYNC[@]}"
	check_services "DNS" "${DNS[@]}"
	check_services "Storage & File Sharing" "${FILESHARE[@]}"
	check_services "Container & Virtualization" "${VIRTUALIZATION[@]}"
        ;;
    12)
        echo "Exiting."
        exit 0
        ;;
    *)
        echo -e "${RED}Invalid selection. Exiting.${NC}"
        exit 1
        ;;
esac
