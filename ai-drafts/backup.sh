#!/bin/bash
# backup.sh - Back up the shop config and orders, keeping the last 7 backups
# Usage: backup.sh [--dry-run]

SHOP_DIR=${SHOP_DIR:-./shop}
BACKUP_DIR=$SHOP_DIR/backups
KEEP=7
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_FILE=$BACKUP_DIR/shop-$TIMESTAMP.tar.gz

DRY_RUN=false
if [ "$1" == "--dry-run" ]; then
  DRY_RUN=true
  echo "Dry run: no changes will be made"
fi

# Create the backup
echo "Creating backup: $BACKUP_FILE"
if [ "$DRY_RUN" = false ]; then
  tar -czf $BACKUP_FILE -C $SHOP_DIR config orders.csv
fi

# Remove old backups, keeping the newest $KEEP
echo "Rotating backups (keeping $KEEP)..."
cd $BACKUP_DIR
if [ "$DRY_RUN" = true ]; then
  ls -t | tail -n +$((KEEP + 1)) | sed 's/^/Would delete: /'
else
  ls -t | tail -n +$((KEEP + 1)) | xargs rm -rf
fi

echo "Backup complete!"
