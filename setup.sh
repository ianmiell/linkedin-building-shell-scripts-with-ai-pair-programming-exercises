#!/usr/bin/env bash
# setup.sh: give the exercise files the ages the videos expect.
# git doesn't keep file modification times, so run this after cloning and after every
# `git switch`. Safe to run as often as you like.
set -euo pipefail

cd "$(dirname "$0")" || exit 1

# Uploads: two are older than 30 days (for clean-uploads.sh), the rest are new.
# touch -t takes [[CC]YY]MMDDhhmm[.SS] with both BSD (macOS) and GNU (Linux) touch.
for f in "old-boots.jpg" "summer sale.jpg"; do
  touch -t 202510011200 "shop/uploads/$f"
done
for f in "logo.jpg" "new-hat.jpg" "recent.jpg" ".draft.jpg"; do
  touch "shop/uploads/$f"
done

# Backups: ten old ones, one a night at 02:00, 1-10 November 2026, so backup.sh has something
# to rotate. These are empty stand-ins; backup.sh makes real archives.
mkdir -p shop/backups
for day in 01 02 03 04 05 06 07 08 09 10; do
  touch -t "202611${day}0200" "shop/backups/shop-202611${day}-020000.tar.gz"
done

echo "setup done: file ages set in shop/uploads and shop/backups"
