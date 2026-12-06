# Challenge 3.6: top visitors report

Use an AI assistant to build `bin/top-visitors.sh`.

## What it does

`bin/top-visitors.sh LOGFILE [N]` prints the top N IP addresses (default 10) in a web server log,
by number of requests, busiest first. For each one, it shows how many of its requests were errors
(status 4xx or 5xx) and the error rate as a percentage to one decimal place:

```
REQUESTS  ERRORS   RATE  IP
     412       3   0.7%  203.0.113.7
     288      15   5.2%  198.51.100.23
```

- If the log file is missing: usage message to stderr, exit 2.
- Hook it into `shopctl report`, so `shopctl report` runs it on `$SHOP_DIR/access.log`.

## How

1. Use the prompt pattern from video 1.3. Paste a few lines of `shop/access.log` into the prompt
   so the AI knows the format: in this log the status code is the ninth field.
2. Check each stage of the AI's pipeline the way video 3.5 does: run it one `|` at a time, with
   `| head`.
3. Check the answer by hand for one IP:
   ```
   grep -c '^203\.0\.113\.7 ' shop/access.log
   ```

The solution video works through `ai-drafts/top-visitors.sh`, one AI's answer.
