# mini-linux-projects

# CompTIA Linux+ Hands-On Projects

Welcome to my repository for practical Linux system administration projects! This repository tracks my progress as I work toward **CompTIA Linux+**, building modular, distro-agnostic Bash administration utilities.

Each project is designed to build practical shell scripting skills, master core Linux utilities, and solidify key administrative workflows with clean CLI UX and exit-code error handling.

---

## 🛠 System Environment
- **OS / Distribution:** Linux Mint 22.3
- **Kernel:** `7.0.0-38-generic`
- **Shell:** Bash (`/bin/bash`)

---

## 🗺️ 12-Week Roadmap

| Week | Project | Key Concepts & Tools | Status |
| :---: | :--- | :--- | :---: |
| **01** | **[System Information Reporter](./sysreport)** | `hostname`, `uname`, `grep`, `cut`, `uptime`, `free`, report generation | ✅ Completed |
| **02** | **[File Organizer](./file-organizer)** | `mv`, `mkdir`, `for` loops, conditional testing (`-f`), parameter handling | ✅ Completed |
| **03** | **[Backup & Restore Utility](./backup-utility)** | `tar`, compression (`gzip`), timestamps (`date`), archive validation | ✅ Completed |
| **04** | **[Disk Space Monitor](./disk-monitor)** | `df`, `awk`, `tr`, numeric conditionals (`-gt`), threshold alerting | ✅ Completed |
| **05** | **[Service Health Checker](./service-checker)** | `systemctl`, service management, process inspection, system logs | ✅ Completed |
| **06** | **[Shared Team Workspace](./shared-workspace)** | `chmod`, `chown`, `chgrp`, user groups, special permissions (SGID, Sticky Bit) | ✅ Completed |
| **07** | **[User & Access Auditing](./user-audit)** | `/etc/passwd`, `/etc/group`, `awk`, `getent`, `passwd -S`, `chage`, `sudo` vs. `wheel` | ✅ Completed |
| **08** | **[Log Analyzer & Alerting](./log-analyzer)** | `journalctl` (`-p`, `--since`), `/var/log/auth.log`, `grep`, `awk`, threshold alerting | ✅ Completed |
| **09** | **[Network Diagnostics Toolkit](./network-diagnostics)** | `ip`, `ping`, `ss`, `getent`, DNS resolution, routing table inspection | ✅ Completed |
| **10** | **[Scheduled Maintenance](./scheduled-maintenance)** | `crontab`, `mktemp`, `systemctl --failed --plain`, `--quick` non-interactive flag, logging | ✅ Completed |
| **11** | **[Linux Admin Toolkit & Git](./admin-toolkit)** | Unified CLI dispatcher (`exec`), dynamic path resolution, POSIX test harness, Git workflows | ✅ Completed |
| **12** | **Server Recovery Assistant** | Diagnostic checklists, log analysis (`journalctl`), system recovery workflows | ⏳ Planned |

---

## 📂 Project Structure

```
.
├── README.md
├── sysreport/
│   ├── sysreport.sh
│   └── report.txt
├── file-organizer/
│   └── organise.sh
├── backup-utility/
│   ├── backup.sh
│   └── restore.sh
├── disk-monitor/
│   └── disk_monitor.sh
├── service-checker/
│   └── service_check.sh
├── shared-workspace/
│   └── workspace_setup.sh
├── user-audit/
│   └── user_audit.sh
├── log-analyzer/
│   └── log_analyzer.sh
├── network-diagnostics/
│   └── net_diag.sh
├── scheduled-maintenance/
│   └── maintenance_check.sh
└── admin-toolkit/
    ├── linux_admin.sh
    └── test_toolkit.sh
