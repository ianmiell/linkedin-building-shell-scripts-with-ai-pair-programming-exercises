# Challenge 4.6: nightly backup with rotation

Use an AI assistant to build `bin/backup.sh`.

## What it does

- Archives `shop/config/` and `shop/orders.csv` into
  `shop/backups/shop-YYYYMMDD-HHMMSS.tar.gz` (for example `shop-20261205-020000.tar.gz`).
- Then deletes all but the newest 7 backups.
- `--dry-run`: says what it would create and delete, and changes nothing.
- Must not delete anything outside `shop/backups/`, whatever goes wrong.
- Exits non-zero if the archive fails.
- Hook it into `shopctl backup`.

Run `./setup.sh` first: it puts ten old backups (1-10 November) in `shop/backups/`, so the rotation
has something to do.

## How

1. Use the prompt pattern from video 1.3, and say which platforms it must run on.
2. Before running anything for real: `--dry-run`, then `bash -n` and `shellcheck`, then read every
   line that deletes something. What happens if a variable in that line is empty, or a `cd` fails?
3. Test the failure case: make the archive fail (`chmod 000 shop/orders.csv`, and
   `chmod 644 shop/orders.csv` afterwards). Does it exit non-zero? Is a broken archive left
   behind, and does it count as one of the seven?
4. Run it twice. `ls shop/backups` should show seven backups each time.

The solution video works through `ai-drafts/backup.sh`, one AI's answer. Don't run that one
without `--dry-run`.
