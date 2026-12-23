# Cron example: nightly backup
 
Runs `scripts/backup_script.sh` every day at 02:00 and saves its output to a log file.
 
## Crontab entry
 
```cron
# min hour day month weekday command
0 2 * * * cd /home/<user>/automation_scripting/01_bash_git && /bin/bash scripts/backup_script.sh >> backups/cron.log 2>&1
```
 
## Schedule
 
| Field   | Value | Meaning     |
|---------|-------|-------------|
| Minute  | `0`   | At minute 0 |
| Hour    | `2`   | At 02:00    |
| Day     | `*`   | Every day   |
| Month   | `*`   | Every month |
| Weekday | `*`   | Any weekday |
