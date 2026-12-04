#!/bin/bash
# Author: Kartik Singh (Roll No: 2601060075)
# Description: Generates a formatted system information report (CPU, RAM, top CPU processes).

set -euo pipefail

STUDENT_NAME="Kartik Singh"
ROLL_NUMBER="2601060075"
CURRENT_DATE="$(date)"

echo "============================================================"
echo "SYSTEM INFORMATION REPORT"
echo "Name: $STUDENT_NAME | Roll No: $ROLL_NUMBER | Date: $CURRENT_DATE"
echo "============================================================"

# CPU model and core count using lscpu (with /proc/cpuinfo fallback)
if command -v lscpu >/dev/null 2>&1; then
  CPU_MODEL="$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
  CPU_CORES="$(nproc 2>/dev/null || lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
else
  CPU_MODEL="$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)"
  CPU_CORES="$(grep -c '^processor' /proc/cpuinfo)"
fi

echo ""
echo "CPU Information:"
echo "  Model : ${CPU_MODEL:-Unknown}"
echo "  Cores : ${CPU_CORES:-Unknown}"

# Total and used memory using free -h and awk
MEM_INFO="$(free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}')"
echo ""
echo "Memory Information:"
echo "  $MEM_INFO"

# Top 3 processes by CPU usage using ps, sort, and head
echo ""
echo "Top 3 Processes by CPU Usage:"
echo "  PID    %CPU  COMMAND"
ps -eo pid,%cpu,comm --no-headers | sort -k2 -nr | head -n 3 | awk '{printf "  %-6s %-5s %s\n", $1, $2, $3}'

echo ""
echo "============================================================"
echo "Report generated successfully."
echo "============================================================"
