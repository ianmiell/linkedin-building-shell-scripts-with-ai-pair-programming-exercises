#!/usr/bin/env bash
# orders-report.sh: orders and revenue by country, biggest revenue first.
# Usage: orders-report.sh [ORDERS_CSV]    (default: $SHOP_DIR/orders.csv, SHOP_DIR default ./shop)
# Expects: order_id,date,customer,email,country,amount, with a header line and no commas
# inside fields. Exit codes: 0 ok, 1 bad rows in the file, 2 usage error.
set -euo pipefail

orders="${1:-${SHOP_DIR:-./shop}/orders.csv}"

if [ ! -s "$orders" ]; then
  echo "$(basename "$0"): no orders file, or it's empty: $orders" >&2
  echo "usage: $(basename "$0") [ORDERS_CSV]" >&2
  exit 2
fi

# Check every row first: six fields, and a number in amount. A quoted field with a comma in it
# ("Smith, Jo") would give seven fields and a wrong report, so stop instead.
if ! awk -F, 'NR > 1 && (NF != 6 || $6 !~ /^[0-9]+(\.[0-9]+)?$/) {
                print "line " NR ": " $0 > "/dev/stderr"; bad = 1 }
              END { exit bad }' "$orders"; then
  echo "$(basename "$0"): bad rows in $orders (above); no report" >&2
  exit 1
fi

printf '%-7s %6s %10s\n' COUNTRY ORDERS REVENUE
awk -F, 'NR > 1 { orders[$5]++; revenue[$5] += $6 }
         END { for (c in revenue) printf "%-7s %6d %10.2f\n", c, orders[c], revenue[c] }' "$orders" |
  sort -k3 -rn
