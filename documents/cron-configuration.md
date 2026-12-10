
# Linux Cron Job Configuration

## Overview

Cron is a Linux utility used to schedule recurring tasks.

It can be used to execute backup scripts automatically at specified times.

**Project status:** If you are currently running your backup script manually, Cron scheduling is a future enhancement and has not yet been implemented.

## Step 1: Understand Cron

Cron uses five fields to define a schedule:

```text
* * * * * command
| | | | |
| | | | +--- Day of week
| | | +----- Month
| | +------- Day of month
| +--------- Hour
+----------- Minute
```

## Step 2: Open the Cron Configuration

On your Ubuntu EC2 instance, open the crontab editor:

```bash
crontab -e
```

Choose an editor if prompted.

## Step 3: Example Daily Backup Schedule

To schedule a backup script to run every day at 2:00 AM, the following entry can be used:

```bash
0 2 * * * /home/ubuntu/backup.sh
```

Replace `/home/ubuntu/backup.sh` with the actual location of your backup script.

## Step 4: Verify the Cron Configuration

List scheduled Cron jobs:

```bash
crontab -l
```

Check the Cron service:

```bash
sudo systemctl status cron
```

## Step 5: Check Execution Logs

If output redirection is configured in the Cron entry, logs can be saved to a file:

```bash
0 2 * * * /home/ubuntu/backup.sh >> /home/ubuntu/backup-cron.log 2>&1
```

Review the log file:

```bash
cat /home/ubuntu/backup-cron.log
```

## Important Notes

- Make sure the backup script has execute permissions.
- Confirm the script works manually before scheduling it.
- Ensure the Cron environment has access to the resources required by the script.
- Monitor backup logs to identify failures.

## Learning Outcomes

- Understanding Linux Cron jobs.
- Learning task scheduling.
- Understanding automated Linux administration.
- Learning basic backup scheduling and monitoring.
