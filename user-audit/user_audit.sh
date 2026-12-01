#!/bin/bash

TITLE="MLSG's User & Access Auditor"
CYAN='\033[1;36m'
BLUE='\033[1;34m'
RED='\033[0;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Under the hood, this script checks the /etc/passwd and /etc/group files for the majority of user auditing

print_banner() {
    echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
    printf "${CYAN}║${BLUE} %-58s ${CYAN}   ║${NC}\n" "$TITLE"
    echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

# The seven fields in /etc/passwd are:
# $1 = username, $2 = password placeholder, $3 = UID, $4 = GID, $5 = GECOS_comment, $6 = home directory
# $7 = shell


audit_interactive_users() {
    echo -e "${BLUE}[ Interactive Login Accounts ]${NC}"
    awk -F: '($3 >= 1000) && ($7 !~ /(nologin|false|sync)$/) { printf " %-18s UID=%-22s Home=%-22s Shell=%s\n", $1, $3, $6, $7 }' /etc/passwd
    echo ""
}

# The four fields in /etc/group are:
# $1 = group name, $2 = password placeholder, $3 = GID, $4 = user list


audit_privileged_access() {
    echo -e "${BLUE}[ Privileged Accounts & Sudo/Wheel Groups ]${NC}"

    echo -e "  ${CYAN}UID 0 Accounts:${NC}"
    awk -F: '($3 == 0) { printf "    - %s (shell: %s)\n", $1, $7 }' /etc/passwd

    for grp in sudo wheel; do
        if getent group "$grp" >/dev/null 2>&1; then
            members=$(getent group "$grp" | awk -F: '{print $4}')
            if [ -n "$members" ]; then
                echo -e "  ${GREEN}Group '$grp' members:${NC} $members"
            else
                echo -e "  ${YELLOW}Group '$grp' exists, no secondary members listed.${NC}"
            fi
        fi
    done
    echo ""
}

# passwd -S outputs seven space-separated fields which are:
# <username> <password status> <last password change> <minimum password age> <warning period> <inactive period>
## Password status indicators:
### P: Has a valid password, L: Password is locked, NP or !: Account has no password 

audit_password_policy() {
    read -p "Enter username to inspect password policy [$(whoami)]: " target_user
    target_user="${target_user:-$(whoami)}"

    if ! id "$target_user" >/dev/null 2>&1; then
        echo -e "${RED}User '$target_user' does not exist.${NC}"
        echo ""
        return 1
    fi

    echo -e "${BLUE}[ Password Status & Aging: $target_user ]${NC}"
    passwd -S "$target_user" 2>/dev/null || echo "  passwd -S requires elevated privileges for full details."
    chage -l "$target_user" 2>/dev/null || echo "  chage -l may require root privileges for full details."
    echo ""
}

print_banner

if [ "$EUID" -ne 0 ]; then
    echo -e "${YELLOW}[ NOTICE ] Running as non-root. Some password/shadow details may be restricted.${NC}"
    echo ""
fi

echo -e "${CYAN}Select audit option:${NC}"
echo "  1) Interactive Login Accounts"
echo "  2) Privileged Accounts & Sudo/Wheel Groups"
echo "  3) Password Status & Aging (chage)"
echo "  4) Run Full Audit"
echo "  5) Exit"
echo ""
read -p "Enter your choice [1-5]: " choice
echo ""

case "$choice" in
    1)
        audit_interactive_users
        ;;
    2)
        audit_privileged_access
        ;;
    3)
        audit_password_policy
        ;;
    4)
        audit_interactive_users
        audit_privileged_access
        audit_password_policy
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
