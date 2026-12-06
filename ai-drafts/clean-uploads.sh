#!/bin/bash
# Delete uploads older than 30 days
DIR=${1:-shop/uploads}
DRY_RUN=false
[ "$2" = "--dry-run" ] && DRY_RUN=true
cd $DIR
for f in $(find . -type f -mtime -30); do
  if [ "$DRY_RUN" = true ]; then
    echo "Would delete $f"
  else
    rm "$f"
    echo "Deleted $f"
  fi
done
exit 0
