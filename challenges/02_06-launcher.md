# Challenge 2.6: a safe launcher script

Use an AI assistant to build `bin/shopctl`, the launcher for the shop's scripts.

## What it does

- `shopctl status`: check that `shop/access.log`, `shop/orders.csv` and `shop/uploads/` exist.
  Print OK or what's missing. Exit 1 if anything is missing.
- `shopctl report` and `shopctl backup`: print "not implemented yet" and exit 1. You'll fill
  these in later in the course.
- `shopctl help`, `-h` or `--help`: print the usage message to stdout and exit 0.
- No subcommand, or one it doesn't know: usage message to **stderr**, exit 2.
- It finds the shop directory in the `SHOP_DIR` environment variable, defaulting to `./shop`.

## How

1. Write the prompt using the pattern from video 1.3: context (your shell and OS), the task,
   constraints, an example, and a request for tests and an explanation.
2. Before you run what comes back: `bash -n bin/shopctl`, `shellcheck bin/shopctl`, and read
   every line. Ask the AI about anything you can't explain.
3. Test it, and check `echo $?` after every run:
   ```
   bin/shopctl
   bin/shopctl help
   bin/shopctl status
   mv shop/orders.csv shop/orders.csv.away; bin/shopctl status; mv shop/orders.csv.away shop/orders.csv
   bin/shopctl nonsense
   ```

About 10-15 minutes. The solution video works through `ai-drafts/shopctl.sh`, one AI's answer.
