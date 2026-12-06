#!/bin/bash
# shopctl - Shop server management tool
# Usage: shopctl {status|report|backup|help}

set -euo pipefail

SHOP_DIR="${SHOP_DIR:-./shop}"

usage() {
  echo "Usage: shopctl {status|report|backup|help}"
  echo ""
  echo "Commands:"
  echo "  status   Check that the shop files exist"
  echo "  report   Generate a report"
  echo "  backup   Back up the shop"
  echo "  help     Show this help message"
}

# Show help
if [ "${1:-}" = "help" ] || [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

# Check a command was given
if [ -z "${1:-}" ]; then
  usage >&2
  exit 2
fi

case "$1" in
  status)
    echo "Checking shop files in $SHOP_DIR..."
    STATUS=0
    for f in "$SHOP_DIR/access.log" "$SHOP_DIR/orders.csv"; do
      if [ -f "$f" ]; then
        echo "  OK: $f"
      else
        echo "  MISSING: $f"
        STATUS=1
      fi
    done
    if [ -d "$SHOP_DIR/uploads" ]; then
      echo "  OK: $SHOP_DIR/uploads"
    else
      echo "  MISSING: $SHOP_DIR/uploads"
      STATUS=1
    fi
    exit "$STATUS"
    ;;
  report)
    echo "Report: not implemented yet"
    exit 1
    ;;
  backup)
    echo "Backup: not implemented yet"
    exit 1
    ;;
  *)
    echo "unknown command: $1" >&2
    usage >&2
    exit 2
    ;;
esac
