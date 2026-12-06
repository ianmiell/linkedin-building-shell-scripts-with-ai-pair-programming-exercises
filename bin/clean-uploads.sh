#!/usr/bin/env bash
# clean-uploads.sh: delete upload files older than N days (default 30).
# Usage: clean-uploads.sh [--days N] [--apply]
# Without --apply it's a dry run: it lists what it would delete and deletes nothing.
# Works on $SHOP_DIR/uploads (SHOP_DIR defaults to ./shop).
# Exit codes: 0 ok (also when there's nothing to delete), 1 no uploads directory, 2 usage error.
set -euo pipefail

dir="${SHOP_DIR:-./shop}/uploads"
days=30
apply=no

usage() {
  echo "usage: $(basename "$0") [--days N] [--apply]"
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --days)
      if [ "$#" -lt 2 ]; then
        usage >&2
        exit 2
      fi
      days="$2"
      shift 2
      ;;
    --apply)
      apply=yes
      shift
      ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      echo "$(basename "$0"): unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

case "$days" in
  '' | *[!0-9]*)
    echo "$(basename "$0"): --days needs a whole number, not '$days'" >&2
    exit 2
    ;;
esac

if [ ! -d "$dir" ]; then
  echo "$(basename "$0"): no uploads directory: $dir" >&2
  exit 1
fi

# The dry run lists exactly what --apply deletes, one file per line on stdout.
if [ "$apply" = yes ]; then
  find "$dir" -type f -mtime +"$days" -print -delete
else
  echo "Dry run. Would delete (use --apply to delete):" >&2
  find "$dir" -type f -mtime +"$days" -print
fi
