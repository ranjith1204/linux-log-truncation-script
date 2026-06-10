#!/bin/bash
echo "start"

THRESHOLD=80

HIGH_USAGE_FILESYSTEMS=$(df -kh | awk -v threshold="$THRESHOLD" 'NR>1 {gsub("%","",$5); if ($5 >= threshold) print $6}')

for MOUNT_POINT in $HIGH_USAGE_FILESYSTEMS
do
    find "$MOUNT_POINT" -type f -name "*.log" 2>/dev/null | while read -r LOG_FILE
    do
        truncate -s 0 "$LOG_FILE"
    done
done
echo "end"
