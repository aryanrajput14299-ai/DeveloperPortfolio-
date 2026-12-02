#!/bin/bash
# Author: Aryan Rajput
# Roll Number: 2601010074
# University: K.R. Mangalam University (Batch 2026-2030)
# Description: Prints a formatted system information report (CPU, RAM, top CPU processes).

set -euo pipefail

STUDENT_NAME="Aryan Rajput"
ROLL_NO="2601010074"
REPORT_DATE=$(date "+%Y-%m-%d %H:%M:%S %Z")

CPU_MODEL=""
CPU_CORES=""

if command -v lscpu >/dev/null 2>&1; then
  CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
  CPU_CORES=$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
fi

if [ -z "$CPU_MODEL" ] && [ -r /proc/cpuinfo ]; then
  CPU_MODEL=$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)
fi

if [ -z "$CPU_CORES" ] && [ -r /proc/cpuinfo ]; then
  CPU_CORES=$(grep -c '^processor' /proc/cpuinfo)
fi

CPU_MODEL=${CPU_MODEL:-"Unavailable"}
CPU_CORES=${CPU_CORES:-"Unavailable"}

MEM_INFO=$(free -h | awk '/^Mem:/ {printf "Total: %s | Used: %s", $2, $3}')

echo "============================================================"
echo "SYSTEM REPORT | Name: ${STUDENT_NAME} | Roll No: ${ROLL_NO} | Date: ${REPORT_DATE}"
echo "============================================================"
echo "CPU Model     : ${CPU_MODEL}"
echo "CPU Cores     : ${CPU_CORES}"
echo "Memory Usage  : ${MEM_INFO}"
echo "------------------------------------------------------------"
echo "Top 3 Processes by CPU Usage:"
printf "  %-8s %-12s %-8s %-8s %s\n" "PID" "USER" "%CPU" "%MEM" "COMMAND"
ps -eo pid=,user=,%cpu=,%mem=,comm= | sort -k3 -nr | head -n 3 | awk '{printf "  %-8s %-12s %-8s %-8s %s\n", $1, $2, $3, $4, $5}'
echo "============================================================"
echo "Report generated successfully."
