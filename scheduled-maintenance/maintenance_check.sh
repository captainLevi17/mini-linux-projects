#!/bin/bash

#LOG_FILE="${LOG_FILE:-$HOME/Projects/mini-linux-projects/scheduled-maintenance/maintenance.log}"
SCRIPT_PATH="$(readlink -f "$0")"
LOG_FILE="$(readlink -f "$0" | sed 's/maintenance_check.sh/maintenance.log/')"
CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'
TITLE='Maintenance Check'

get_crontab() {
    crontab -l 2>/dev/null || true
}

check_existing_crontabs() {
    echo -e "${CYAN}[Existing Crontabs]${NC}"
    current=$(get_crontab)
    if [ -z "$current" ]; then
        echo -e "  ${YELLOW}No crontab entries found for $USER.${NC}"
    else
        echo "$current" | sed 's/^/  /'
    fi
    echo ""
}

view_crontabs() {
    echo -e "${CYAN}[Current Crontab (Numbered)]${NC}"
    current=$(get_crontab)
    if [ -z "$current" ]; then
        echo "  (empty)"
    else
        echo "$current" | nl -ba | sed 's/^/  /'
    fi
    echo ""
}

add_crontab_entry() {
    echo "Choose a schedule preset for this script:"
    echo "  1) Daily at 08:00"
    echo "  2) Weekly on Sunday at 09:00"
    echo "  3) Custom cron expression"
    read -p "Preset [1-3]: " preset

    case "$preset" in
        1) schedule="0 8 * * *" ;;
        2) schedule="0 9 * * 0" ;;
        3) read -p "Enter 5-field schedule (e.g. '*/30 * * * *'): " schedule ;;
        *) echo -e "${RED}Invalid preset.${NC}"; return ;;
    esac

    entry="$schedule /bin/bash $SCRIPT_PATH --quick"
    tmp_cron=$(mktemp)
    get_crontab > "$tmp_cron"

    if grep -Fxq "$entry" "$tmp_cron"; then
        echo -e "${YELLOW}Entry already exists.${NC}"
    else
        echo "$entry" >> "$tmp_cron"
        crontab "$tmp_cron"
        echo -e "${GREEN}Added:${NC} $entry"
    fi

    rm -f "$tmp_cron"
    echo ""
}

remove_crontab_entry() {
    tmp_cron=$(mktemp)
    get_crontab > "$tmp_cron"

    if [ ! -s "$tmp_cron" ]; then
        echo -e "${YELLOW}Crontab is already empty.${NC}"
        rm -f "$tmp_cron"
        return
    fi

    nl -ba "$tmp_cron" | sed 's/^/  /'
    read -p "Enter line number to remove (or 0 to cancel): " line_num

    if [ "$line_num" -eq 0 ] 2>/dev/null; then
        rm -f "$tmp_cron"
        return
    fi

    if sed -n "${line_num}p" "$tmp_cron" | grep -q .; then
        sed -i "${line_num}d" "$tmp_cron"
        crontab "$tmp_cron"
        echo -e "${GREEN}Removed line $line_num.${NC}"
    else
        echo -e "${RED}Invalid line number.${NC}"
    fi

    rm -f "$tmp_cron"
    echo ""
}

quick_maintenance_check() {
    ts=$(date '+%Y-%m-%d %H:%M:%S')
    {
        echo "=== Quick Maintenance: $ts ==="
        if command -v systemctl >/dev/null 2>&1; then
            failed=$(systemctl --failed --no-legend --plain 2>/dev/null | awk '{print $1}')
            if [ -z "$failed" ]; then
                echo "  [OK] No failed systemd units"
            else
                echo "  [WARN] Failed units: $(echo "$failed" | tr '\n' ' ')"
            fi
        fi
        root_use=$(df -P / | grep -w "/" | awk '{print $5}')
        echo "  [INFO] Root usage: ${root_use}%"
        echo ""
    } | tee -a "$LOG_FILE"
}

# Non-interactive mode for cron jobs
if [ "$1" = "--quick" ]; then
    quick_maintenance_check
    exit 0     
fi

echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
printf "${CYAN}║${BLUE} %-58s ${CYAN}  ║${NC}\n" "$TITLE"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
sleep 0.5s


# 1. Check existing crontabs on launch
check_existing_crontabs

# 2. Interactive menu
while true; do
    echo "Cron & Maintenance Menu:"
    echo "  1) View crontabs"
    echo "  2) Add crontab entry"
    echo "  3) Remove crontab entry"
    echo "  4) Run quick maintenance check"
    echo "  5) Exit"
    read -p "Choice [1-5]: " choice
    echo ""

    case "$choice" in
        1) view_crontabs ;;
        2) add_crontab_entry ;;
        3) remove_crontab_entry ;;
        4) quick_maintenance_check ;;
        5) exit 0 ;;
        *) echo -e "${RED}Invalid choice.${NC}" ;;
    esac
done

