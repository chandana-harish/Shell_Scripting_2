#!/bin/bash

# disk_alert.sh

# Purpose: Monitor disk usage and alert when threshold exceeded

# Author:chandana h

# Date: 2026-02-18
 
 
# Configuration
 
THRESHOLD=80                    # Alert threshold in percentage

LOGFILE="/var/log/disk_alert.log"

EMAIL="admin@example.com"       
 
 
# Functions
 
# Log message with timestamp

log_message() {

    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOGFILE"

}
 
# Send alert email

send_alert() {

    local message="$1"

    echo "$message" | mail -s "Disk Alert: $(hostname)" "$EMAIL"

}
 
# Check required commands

check_commands() {

    for cmd in df mail; do

        if ! command -v $cmd &>/dev/null; then

            echo "Error: $cmd not found. Exiting."

            exit 1

        fi

    done

}
 
# Main Script
 
 
check_commands
 
# Create log file if not exists

touch "$LOGFILE" 2>/dev/null

chmod 600 "$LOGFILE"
 
# Loop over mounted partitions

df -h --output=pcent,target --exclude-type=tmpfs --exclude-type=devtmpfs | tail -n +2 | while read percent mountpoint; do

    # Remove % sign

    usage=${percent%\%}
 
    # Validate numeric value

    if ! [[ "$usage" =~ ^[0-9]+$ ]]; then

        log_message "Skipping $mountpoint: non-numeric usage value ($percent)"

        continue

    fi
 
    # Check threshold

    if [ "$usage" -ge "$THRESHOLD" ]; then

        message="Disk usage high on $mountpoint: ${usage}%"

        log_message "$message"

        send_alert "$message"

    fi

done
 
exit 0
 
 
 
---commands

1. #!/bin/bash

2.echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOGFILE"
 
3. date

date '+%Y-%m-%d %H:%M:%S'
 
4.mail

echo "$message" | mail -s "Disk Alert: $(hostname)" "$EMAIL"
 
5. command -v

command -v df
 
6. exit

exit 1

exit 0
 
7. touch

touch "$LOGFILE"
 
8. chmod

chmod 600 "$LOGFILE"

chmod +x /usr/local/bin/disk_alert.sh
 
9. df

df -h --output=pcent,target --exclude-type=tmpfs --exclude-type=devtmpfs
 
10. tail -n +2

... | tail -n +2
 
11. while read

while read percent mountpoint; do
 
 
 
 