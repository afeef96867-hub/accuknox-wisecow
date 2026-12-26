#!/usr/bin/env bash

URL="${1:-https://wisecow.local}"
LOG_FILE="./app_health.log"
TIMEOUT=5

TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
HTTP_STATUS=$(curl -kL -o /dev/null -s -w "%{http_code}" --max-time "$TIMEOUT" "$URL")

if [ "$HTTP_STATUS" -ge 200 ] && [ "$HTTP_STATUS" -lt 300 ]; then
  echo "[$TIMESTAMP] [UP] $URL is functioning correctly (HTTP Status: $HTTP_STATUS)" | tee -a "$LOG_FILE"
  exit 0
else
  echo "[$TIMESTAMP] [DOWN] $URL is unavailable or not responding (HTTP Status: $HTTP_STATUS)" | tee -a "$LOG_FILE"
  exit 1
fi
