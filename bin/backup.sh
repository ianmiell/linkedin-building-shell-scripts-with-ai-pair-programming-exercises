#!/usr/bin/env bash
# backup.sh: archive the shop's config and orders, and keep only the newest 7 backups.
# Usage: backup.sh [--dry-run]
# Backups are $SHOP_DIR/backups/shop-YYYYMMDD-HHMMSS.tar.gz (SHOP_DIR defaults to ./shop).
# Exit codes: 0 ok, 1 the archive failed, 2 usage error.
set -euo pipefail

SHOP_DIR="${SHOP_DIR:-./shop}"
BACKUP_DIR="$SHOP_DIR/backups"
keep=7

dry_run=false
case "${1:-}" in
  "") ;;
  --dry-run) dry_run=true ;;
  *)
    echo "usage: $(basename "$0") [--dry-run]" >&2
    exit 2
    ;;
esac

if [ ! -d "$BACKUP_DIR" ]; then
  echo "$(basename "$0"): no backup directory: $BACKUP_DIR" >&2
  exit 1
fi

# 1. Archive: write to a temp file in the same directory, and rename it only if tar worked.
name="$BACKUP_DIR/shop-$(date +%Y%m%d-%H%M%S).tar.gz"
if $dry_run; then
  echo "would create: $name"
else
  tmp=$(mktemp "${BACKUP_DIR:?}/.partial-XXXXXX")
  trap 'rm -f "$tmp"' EXIT
  tar -czf "$tmp" -C "$SHOP_DIR" config orders.csv
  mv "$tmp" "$name"
  echo "created: $name"
fi

# 2. Rotate: the glob sorts by name, and the names sort by time, oldest first.
backups=( "${BACKUP_DIR:?}"/shop-*.tar.gz )
n=${#backups[@]}
if [ ! -e "${backups[0]}" ] || [ "$n" -le "$keep" ]; then
  exit 0
fi
old=( "${backups[@]:0:n-keep}" )
for f in "${old[@]}"; do
  if $dry_run; then
    echo "would delete: $f"
  else
    rm -f -- "$f"
    echo "deleted: $f"
  fi
done
