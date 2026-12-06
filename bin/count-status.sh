#!/usr/bin/env bash
# count-status.sh: how many requests returned each HTTP status code, most common first.
# Usage: count-status.sh LOGFILE
set -euo pipefail

if [ $# -ne 1 ] || [ ! -f "$1" ]; then
  echo "usage: $(basename "$0") LOGFILE" >&2
  exit 2
fi

# In the combined log format the status code is the ninth field.
awk '{ print $9 }' "$1" | sort | uniq -c | sort -rn
