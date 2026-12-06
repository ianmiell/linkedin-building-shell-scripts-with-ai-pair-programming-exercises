#!/bin/bash
set -euo pipefail
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
echo "temp file: $tmp"
sort shop/orders.csv > "$tmp"
refunds=$(grep -c REFUND "$tmp")
echo "refunds: $refunds"
