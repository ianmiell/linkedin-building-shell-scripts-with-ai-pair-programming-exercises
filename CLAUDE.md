# Shop scripts
- Scripts are bash, must run on macOS bash 3.2 and Ubuntu bash 5.
- Start every script with set -euo pipefail. Quote all variables.
- Errors go to stderr; exit 0 only on success, 2 for usage errors.
- Anything that deletes files has a --dry-run flag and defaults to it.
- Run shellcheck on every script you change.
