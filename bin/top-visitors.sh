#!/usr/bin/env bash
# top-visitors.sh: the busiest IP addresses in a web server log, with their error rates.
# Usage: top-visitors.sh LOGFILE [N]    (N defaults to 10)
set -euo pipefail

usage() {
  echo "usage: $(basename "$0") LOGFILE [N]" >&2
}

log="${1:-}"
n="${2:-10}"

if [ -z "$log" ] || [ ! -f "$log" ]; then
  usage
  exit 2
fi
case "$n" in
  '' | *[!0-9]*)
    echo "$(basename "$0"): N must be a whole number, not '$n'" >&2
    exit 2
    ;;
esac

printf '%8s %7s %6s  %s\n' REQUESTS ERRORS RATE IP

# One pass over the log: count requests and errors (status, field 9, starting 4 or 5) per IP.
# awk does the percentage, because Bash arithmetic is whole numbers only.
awk '{ req[$1]++; if ($9 ~ /^[45]/) err[$1]++ }
     END { for (ip in req) printf "%8d %7d %5.1f%%  %s\n", req[ip], err[ip], 100 * err[ip] / req[ip], ip }' "$log" |
  sort -rn | head -n "$n"
