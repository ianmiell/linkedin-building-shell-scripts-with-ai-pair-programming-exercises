#!/bin/bash
# top-visitors.sh - Show the busiest IP addresses in a web server log
# Usage: top-visitors.sh LOGFILE [N]

LOG=$1
N=${2:-10}

if [ ! -f "$LOG" ]; then
  echo "Usage: $0 LOGFILE [N]" >&2
  exit 2
fi

printf "%-9s %-7s %-6s %s\n" "REQUESTS" "ERRORS" "RATE" "IP"

# Count requests per IP, busiest first
awk '{count[$1]++} END {for (ip in count) print count[ip], ip}' "$LOG" | sort -r | head -n "$N" |
while read requests ip; do
  # Count 4xx and 5xx responses for this IP (status is field 9)
  errors=$(grep "^$ip " "$LOG" | awk '$9 >= 400' | wc -l)
  rate=$(( errors * 100 / requests ))
  printf "%8d %7d %5d%%  %s\n" "$requests" "$errors" "$rate" "$ip"
done
