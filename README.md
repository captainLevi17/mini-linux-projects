# mini-linux-projects

# CompTIA Linux+ Hands-On Projects

Welcome to my repository for practical Linux system administration projects! This repository tracks my progress as I study for the **CompTIA Linux+** certification through weekly hands-on mini-projects.

Each project is designed to build practical shell scripting skills, master core Linux utilities, and solidify key concepts required for real-world system administration and the Linux+ exam.

---

## 🛠 System Environment
- **OS / Distribution:** Linux Mint 22.3
- **Kernel:** `7.0.0-38-generic`
- **Shell:** Bash (`/bin/bash`)

---

## 🗺️ 12-Week Roadmap

| Week | Project | Key Concepts & Tools | Status |
| :---: | :--- | :--- | :---: |
| **01** | **[System Information Reporter](./sysreport)** | `hostname`, `uname`, `grep`, `cut`, `uptime`, `free`, `df`, pipes, command substitution, stdout redirection | ✅ Completed |
| **02** | **[File Organizer](./file-organizer)** | `mv`, `mkdir`, `for` loops, conditional testing (`-f`), parameter expansion (`${##*.}`) | ✅ Completed |
| **03** | **[Backup & Restore Utility](./backup-utility)** | `tar`, compression (`gzip`), timestamps (`date`), archive creation (`-c`), interactive selection, restoration testing (`-x -C`) |  ✅ Completed |
| **04** | **[Disk Space Monitor](./disk-monitor)** | `df`, `awk`, `tr`, numeric conditionals (`-gt`), threshold alerting | ✅ Completed |
| **05** | **[Service Health Checker]** | `systemctl`, service management, process inspection, system logs | ✅ Completed |
| **06** | **[Shared Team Workspace]** | `chmod`, `chown`, `chgrp`, user groups, special permissions (SGID, Sticky Bit) | ✅ Completed |
| **07** | **[Network Diagnostics Toolkit]** | `ip`, `ping`, `ss`, `getent`, DNS resolution, routing table inspection | ✅ Completed |
| **08** | **Simple Web Status Page** | Local web servers, port binding, HTTP status codes, service logging | ⏳ Upcoming |
| **09** | **Secure SSH Setup** | Key-based authentication, file permissions (`.ssh/`), firewall rules, SSH hardening | ⏳ Upcoming |
| **10** | **Scheduled Maintenance** | `cron`, `systemd` timers, automated tasks, environment variables in non-interactive shells | ⏳ Upcoming |
| **11** | **Linux Admin Toolkit & Git** | Modular scripting, reusable functions, version control best practices | ⏳ Upcoming |
| **12** | **Server Recovery Assistant** | Diagnostic checklists, log analysis (`journalctl`), system recovery planning | ⏳ Upcoming |

---

## 📂 Project Structure

```
├── README.md
├── sysreport/
│   ├── sysreport.sh
│   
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
└── user-audit/
    └── user_audit.sh
```
