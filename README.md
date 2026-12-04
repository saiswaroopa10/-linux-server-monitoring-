# Linux Server Monitoring Project

## 1. Project Overview

This project monitors Linux system health using a Bash shell script.

It collects CPU load, memory usage, and disk usage information, identifies warning conditions, and stores monitoring reports in log files.

Cron is used to automate monitoring.

## 2. Project Objectives

- Monitor CPU load.
- Monitor memory usage.
- Monitor disk usage.
- Identify high resource usage.
- Generate server health reports.
- Automate monitoring using Cron.

## 3. Technologies Used

- Ubuntu Linux (WSL2)
- Bash Shell Scripting
- Linux Commands
- Cron
- Git and GitHub

## 4. Project Structure

```text
linux-server-monitoring/
├── README.md
├── documentation/
├── logs/
│   ├── health_check.log
│   └── cron_test.log
└── scripts/
    ├── health_check.sh
    └── health_check_backup.sh

```

## 5. Monitoring Features

### CPU Monitoring
- Reads the 1-minute load average.
- Detects available processing units using nproc.
- Calculates a warning threshold at 80% of the processing unit count.
- Displays a warning when the threshold is reached.

Note: Load average is not the same as CPU utilization.

### Memory Monitoring
- Collects memory information using free.
- Calculates estimated memory usage using available memory.
- Displays a warning when usage reaches 80%.

### Disk Monitoring
- Collects disk information using df.
- Checks root filesystem usage (/).
- Displays a warning when disk usage reaches 80%.

### Overall Server Status
- Displays HEALTHY when all monitored resources are below their warning thresholds.
- Displays WARNING when a monitored resource reaches its threshold.

## 6. How to Run

Navigate to the project directory:

    cd ~/linux-server-monitoring

Execute the monitoring script:

    bash scripts/health_check.sh

## 7. Log Monitoring

Monitoring reports are stored in:

    logs/health_check.log

View the latest reports:

    tail -n 15 logs/health_check.log

## 8. Cron Automation

The monitoring script is scheduled to run every day at 9:00 AM.

Cron expression:

    0 9 * * * /bin/bash /home/sai/linux-server-monitoring/scripts/health_check.sh

Check scheduled jobs:

    crontab -l

Check Cron service:

    sudo service cron status

Note: In WSL2, Ubuntu and the Cron service must be running for scheduled jobs to execute.

## 9. Testing and Validation

The following tests have been performed:

- Bash syntax validation using bash -n.
- Manual execution of the monitoring script.
- CPU load monitoring.
- Memory usage monitoring.
- Disk usage monitoring.
- Log file generation.
- Cron service status verification.
- Temporary Cron test job execution.

## 10. Learning Outcomes

- Linux file and directory management.
- User and group management.
- File permissions.
- Process management.
- System resource monitoring.
- Linux log management.
- Bash scripting and functions.
- Conditional statements.
- Cron job automation.
- Git and GitHub.

## 11. Current Limitations

- Disk monitoring currently checks only the root filesystem.
- CPU monitoring uses load average, not direct CPU utilization.
- Cron automation in WSL depends on the Ubuntu environment running.

## 12. Project Status

Core monitoring script implemented and tested.

Cron scheduling configured and temporary Cron execution verified.

Documentation and final GitHub publication are in progress.
