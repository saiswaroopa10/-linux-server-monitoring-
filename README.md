# Linux Server Monitoring Project

## Project Overview
This project demonstrates Linux system administration skills by creating a server health monitoring script and automating its execution using Cron.

## Objectives
- Monitor CPU load.
- Check memory usage.
- Monitor disk usage.
- Identify warning conditions.
- Generate server health reports.
- Store monitoring reports in log files.
- Automate monitoring using Cron.

## Technologies Used
- Ubuntu Linux (WSL2)
- Bash Shell Scripting
- Linux Commands
- Cron
- Git and GitHub

## Project Structure

```text
linux-server-monitoring/
├── documentation/
├── logs/
│   └── health_check.log
├── scripts/
│   ├── health_check.sh
│   └── health_check_backup.sh
├── urls.txt
└── README.md
```

## How to Run

1. Open the Ubuntu terminal.
2. Navigate to the project directory.
3. Execute the monitoring script:

```bash
./scripts/health_check.sh
```

## Automation Using Cron

The script is scheduled to run every day at 9:00 AM IST.

```bash
0 9 * * * /bin/bash /home/sai/linux-server-monitoring/scripts/health_check.sh
```

## Log Monitoring

Monitoring reports are stored in:

```text
logs/health_check.log
```

To view the latest log entries:

```bash
tail -n 15 logs/health_check.log
```

## Learning Outcomes
- Linux file and directory management
- User and group management
- File permissions
- Process and service management
- System resource monitoring
- Linux networking and logs
- Bash scripting and functions
- Conditional statements and loops
- Cron job automation
- Git version control

## Project Status
Completed practical implementation of a Linux server monitoring script and Cron-based scheduling.
