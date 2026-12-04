# Linux Server Monitoring - Monitoring Logic

## 1. Project Purpose

The monitoring script checks Linux server resources and identifies possible performance problems.

It monitors:
- CPU load
- Memory usage
- Disk usage
- Overall server health

## 2. CPU Monitoring

Commands used:
- uptime
- nproc
- awk

Logic:
1. Read the 1-minute load average from /proc/loadavg.
2. Identify the number of available processing units using nproc.
3. Calculate the warning threshold as 80% of the processing unit count.
4. Compare the current load average with the threshold.
5. Display a warning if the load reaches or exceeds the threshold.

Note: Load average measures system load, not CPU utilization percentage.

## 3. Memory Monitoring

Command used:
- free

Logic:
1. Collect memory information using free.
2. Read total memory and available memory.
3. Calculate estimated memory usage:

   Memory Usage = ((Total Memory - Available Memory) / Total Memory) * 100

4. Display a warning if memory usage reaches or exceeds 80%.

## 4. Disk Monitoring

Commands used:
- df
- awk
- tr

Logic:
1. Check root filesystem usage using df.
2. Extract the disk usage percentage.
3. Remove the percentage symbol using tr.
4. Compare disk usage with the 80% threshold.
5. Display a warning if disk usage reaches or exceeds 80%.

## 5. Overall Health Status

The script starts with the status HEALTHY.

If CPU, memory, or disk usage reaches its warning threshold, the status changes to WARNING.

The final status is displayed in the monitoring report.

## 6. Logging

The script uses tee to:
- Display monitoring output in the terminal.
- Append monitoring output to health_check.log.

## 7. Automation

Cron is configured to execute the monitoring script every day at 9:00 AM.

The Cron service must be running, and the WSL environment must remain active for the scheduled job to execute.

## 8. Current Limitations

- CPU load average is used instead of direct CPU utilization.
- Only the root filesystem is monitored.
- Warning thresholds are fixed at 80%.
