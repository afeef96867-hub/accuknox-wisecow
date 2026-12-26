#!/usr/bin/env bash

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80
PROC_THRESHOLD=300
LOG_FILE="./system_health.log"

log_message() {
  local level="$1"
  local message="$2"
  local timestamp
  timestamp=$(date "+%Y-%m-%d %H:%M:%S")
  echo "[$timestamp] [$level] $message" | tee -a "$LOG_FILE"
}

CPU_USAGE=$(top -bn1 | awk '/Cpu\(s\)/ {print int(100 - $8)}')
MEM_USAGE=$(free | awk '/Mem:/ {printf("%.0f", $3/$2 * 100)}')
DISK_USAGE=$(df / | awk 'NR==2 {gsub("%",""); print $5}')
PROC_COUNT=$(ps -e --no-headers | wc -l)

log_message "INFO" "Metrics -> CPU: ${CPU_USAGE}% | Memory: ${MEM_USAGE}% | Disk: ${DISK_USAGE}% | Processes: ${PROC_COUNT}"

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
  log_message "ALERT" "High CPU usage detected: ${CPU_USAGE}% (Threshold: ${CPU_THRESHOLD}%)"
fi

if [ "$MEM_USAGE" -gt "$MEM_THRESHOLD" ]; then
  log_message "ALERT" "High Memory usage detected: ${MEM_USAGE}% (Threshold: ${MEM_THRESHOLD}%)"
fi

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
  log_message "ALERT" "High Disk usage detected: ${DISK_USAGE}% (Threshold: ${DISK_THRESHOLD}%)"
fi

if [ "$PROC_COUNT" -gt "$PROC_THRESHOLD" ]; then
  log_message "ALERT" "High number of running processes: ${PROC_COUNT} (Threshold: ${PROC_THRESHOLD})"
fi
