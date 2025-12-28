#!/bin/bash
LOG_DIR="/var/log/sysmonitor"
TS="$(date '+%Y-%m-%d %H:%M:%S')"

{
  echo "==== System Metrics at ${TS} ===="
  echo "--- uptime ---"
  uptime
  echo "--- top 5 CPU processes ---"
  ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6
  echo "--- memory (free -h) ---"
  free -h
  echo "--- disk usage (df -h) ---"
  df -h
  echo "--- top 5 directories in / (du -sh) ---"
  du -sh /* 2>/dev/null | sort -h | tail -n 5
  echo
} >> "${LOG_DIR}/system_metrics.log"
