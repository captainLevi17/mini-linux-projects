#!/bin/sh
set -u

REPO_ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"

run_tool() {
    script="$REPO_ROOT/$1"
    shift
    if [ ! -r "$script" ]; then
        printf 'Missing script: %s\n' "$script" >&2
        exit 1
    fi
    if [ -x "$script" ]; then
        exec "$script" "$@"
    fi
    exec bash "$script" "$@"
}


usage() {
    cat << 'USAGE'
Usage: linux_admin.sh <command> [args...]

Commands:
  sys      System information reporter
  disk     Disk space monitor
  svc      Service health checker
  audit    User & access auditing
  logs     Log analyzer & alerting
  net      Network diagnostics toolkit
  cron     Scheduled maintenance (supports --quick)
  status   Show git status and recent commits for this repo
USAGE
}

cmd="${1:-}"
[ -n "$cmd" ] || { usage; exit 1; }
shift

case "$cmd" in
    sys)    run_tool "sysreport/sysreport.sh" "$@" ;;
    disk)   run_tool "disk-monitor/disk_monitor.sh" "$@" ;;
    svc)    run_tool "service-checker/service_check.sh" "$@" ;;
    audit)  run_tool "user-audit/user_audit.sh" "$@" ;;
    logs)   run_tool "log-analyzer/log_analyzer.sh" "$@" ;;
    net)    run_tool "network-diagnostics/net_diag.sh" "$@" ;;
    cron)   run_tool "scheduled-maintenance/maintenance_check.sh" "$@" ;;
    status) git -C "$REPO_ROOT" status -s && git -C "$REPO_ROOT" log -n 5 --oneline ;;
    -h|--help|help) usage ;;
    *) printf 'Unknown command: %s\n\n' "$cmd" >&2; usage; exit 1 ;;
esac
