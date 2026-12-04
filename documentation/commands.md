# Linux Commands Used in the Project

## 1. System Information

| Command | Purpose |
|---|---|
| whoami | Displays the current user |
| hostname | Displays the system hostname |
| date | Displays the current date and time |
| uptime | Displays system uptime and load average |
| nproc | Displays the number of processing units |

## 2. Memory Monitoring

| Command | Purpose |
|---|---|
| free -h | Displays memory usage in human-readable format |
| awk | Extracts and calculates memory information |

## 3. Disk Monitoring

| Command | Purpose |
|---|---|
| df -h / | Displays disk usage of the root filesystem |
| tr -d '%' | Removes the percentage symbol from disk usage |

## 4. File and Log Management

| Command | Purpose |
|---|---|
| cat | Displays file contents |
| tail -n 15 | Displays the last 15 lines of a file |
| mkdir | Creates a directory |
| touch | Creates an empty file |
| ls -la | Lists files, including hidden files |

## 5. Script Validation and Execution

| Command | Purpose |
|---|---|
| bash -n script.sh | Checks Bash script syntax |
| bash script.sh | Executes a Bash script |

## 6. Cron Management

| Command | Purpose |
|---|---|
| crontab -l | Displays scheduled Cron jobs |
| sudo service cron status | Checks the Cron service status |

## 7. Learning Outcome

These commands help an administrator inspect system information, monitor resources, manage files, validate scripts, and automate recurring tasks.
