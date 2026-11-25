#!/bin/bash

CYAN='\033[1;36m'
BLUE='\033[1;34m'
RED='\033[0;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

TITLE="MLSG's Shared Workspace Provisioner"

echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
printf "${CYAN}║${BLUE} %-58s ${CYAN}   ║${NC}\n" "$TITLE"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
echo ""

if [ "$EUID" -ne 0 ]; then
    echo -e "${YELLOW}[ NOTICE ] Not running as root. Group creation and ownership changes may fail.${NC}"
    echo -e "${YELLOW}           Tip: Run with 'sudo ./workspace_setup.sh' for full provisioning.${NC}"
    echo ""
fi

read -p "Enter target workspace directory [/tmp/team-workspace]: " target_dir
target_dir="${target_dir:-/tmp/team-workspace}"

read -p "Enter team group name [devteam]: " team_group
team_group="${team_group:-devteam}"

echo ""
echo "1) SGID only (2770) - Shared group ownership, anyone in group can delete/rename"
echo "2) SGID + Sticky Bit (3770) - Shared group ownership + protects others' files from deletion"
read -p "Select permission mode [2]: " perm_choice
perm_choice="${perm_choice:-2}"

case "$perm_choice" in
    1)
        mode="2770"
        mode_desc="SGID (2770)"
        ;;
    2)
        mode="3770"
        mode_desc="SGID + Sticky Bit (3770)"
        ;;
    *)
        echo -e "${RED}Invalid permission choice. Exiting.${NC}"
        exit 1
	;;
esac

echo ""

# Ensure group exists
if getent group "$team_group" >/dev/null 2>&1; then
    echo -e "[ ${GREEN}OK${NC} ] Group '$team_group' already exists."
else
    echo -e "[ ${YELLOW}INFO${NC} ] Creating group '$team_group'..."
    if groupadd "$team_group"; then
        echo -e "[ ${GREEN}OK${NC} ] Group '$team_group' created."
    else
        echo -e "[ ${RED}ERROR${NC} ] Failed to create group '$team_group'. Try running with sudo."
        exit 1
    fi
fi

# Prompt user to add users to the group
echo "Do you want to add users to the group? [y/N]"
read add_user
add_user="${add_user:-N}"

case "$add_user" in
	N|n|No|Nope)
		echo ""
		sleep 0.5s
		echo "Sure, we're not adding any users";;
	y|Y|Yes|Yeah)
		echo ""
		sleep 0.5s
		echo "No problem"
		echo ""
		echo "Please enter the name of the users to add to the group (separated by space, e.g user1 user2 user3)"
		read -ra users
		sleep 0.5s
		for user in "${users[@]}"
		do
			if getent passwd "$user" >/dev/null 2>&1;
			then
				usermod -aG "$team_group" "$user" 
				echo "$user has been added to the $team_group"
			else
				echo "$user does not exist and will not be added"
			fi
		done
		sleep 1s;;
	*)
		echo "Invalid input, not adding any users";;
esac

# Create directory
mkdir -p "$target_dir"
echo -e "[ ${GREEN}OK${NC} ] Directory '$target_dir' ready."

# Assign group ownership
if chown ":$team_group" "$target_dir"; then
    echo -e "[ ${GREEN}OK${NC} ] Group ownership set to '$team_group'."
else
    echo -e "[ ${RED}ERROR${NC} ] Failed to set group ownership on '$target_dir'."
    exit 1
fi

# Apply permissions including special bits
if chmod "$mode" "$target_dir"; then
    echo -e "[ ${GREEN}OK${NC} ] Applied $mode_desc on '$target_dir'."
else
    echo -e "[ ${RED}ERROR${NC} ] Failed to apply permissions '$mode'."
    exit 1
fi

echo ""
echo -e "${BLUE}Verification:${NC}"
ls -ld "$target_dir"
