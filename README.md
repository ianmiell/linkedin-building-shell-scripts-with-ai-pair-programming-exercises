# Building Shell Scripts with AI Pair Programming: exercise files

Exercise files for the LinkedIn Learning course *Building Shell Scripts with AI Pair Programming:
Write, Read, and Fix Bash Scripts*.

Through the course you build a small toolkit for a (fictional) web shop's server: a launcher,
`shopctl`, and the scripts it runs.

## Getting started

```
git clone <this repo>
cd <this repo>
./setup.sh
```

You need:

- Bash. macOS's built-in `/bin/bash` (3.2) is fine for almost everything; the videos say when
  something needs Bash 4 or later. On Windows, use WSL or the GitHub Codespace (below).
- [ShellCheck](https://www.shellcheck.net): `brew install shellcheck`, `sudo apt install
  shellcheck`, or paste scripts into shellcheck.net.
- Git.
- An AI assistant. Any free chat assistant is enough; a terminal agent is optional.

**Run `./setup.sh` after cloning and after every `git switch`.** Git doesn't keep file
modification times, and some exercises depend on how old a file is (cleaning up old uploads,
rotating backups). `setup.sh` sets them. It's safe to run as often as you like.

### Codespaces

Open the repo in a GitHub Codespace and you get Ubuntu with Bash 5, ShellCheck and `jq`, with
`setup.sh` already run. That's GNU tools, not macOS's BSD ones: when a video shows a difference
between the two, you'll see the Linux side.

## Branches

Each video with hands-on work has a pair of branches, named after the video number:

- `CC_VVb`: the files as they are at the **beginning** of video CC.VV.
- `CC_VVe`: the files as they are at the **end** of it.

So for video 2.3, `git switch 02_03b` to follow along, or `git switch 02_03e` to see the
result. Challenge videos have only a `b` branch; the matching solution video has the `e` branch.
`main` is the finished toolkit, the same as `05_04e`.

```
git branch -a           # list them
git switch 03_06b       # move to one
./setup.sh              # then reset the file ages
```

If you've changed files on one branch, `git switch` may refuse to move. `git stash` keeps your
changes for later; `git restore .` throws them away.

| Video | What changes |
|---|---|
| 1.1-1.2 | The shop's files, no scripts yet |
| 1.3 | `CLAUDE.md` and `bin/count-status.sh` |
| 1.4 | `examples/debug_script.sh`, broken in `b`, fixed in `e` |
| 2.1 | `bin/shopctl` created |
| 2.3 | `shopctl` reads a subcommand and its arguments |
| 2.6 / 2.7 | Challenge: a safe launcher. `02_06b` has the brief and the AI draft; `02_07e` the reference `shopctl` |
| 3.6 / 3.7 | Challenge: top visitors report. `bin/top-visitors.sh`, run by `shopctl report` |
| 4.1 | `shopctl` split into functions |
| 4.4 | `examples/ascript.sh` and `examples/report.sh`, the strict mode demos |
| 4.6 / 4.7 | Challenge: nightly backup with rotation. `bin/backup.sh`, run by `shopctl backup` |
| 5.1 | `bin/orders-report.sh`, also run by `shopctl report` |
| 5.2 | `bin/clean-uploads.sh`, run by `shopctl clean` |
| 5.4 | `CHECKLIST.md`, the review checklist |

Videos not in the table don't change any files: their `b` and `e` branches are the same as the
`e` branch before them.

## What's here

```
shop/                 the web shop's server directory
  access.log          today's web server log (combined log format)
  access.log.1        yesterday's
  orders.csv          order_id,date,customer,email,country,amount
  config/shop.conf
  uploads/            product images (empty stand-ins; one has a space in its name)
  backups/            backup.sh writes here; setup.sh adds ten old ones
bin/                  the scripts you build
  shopctl             the launcher: shopctl status|report|backup|clean|help
ai-drafts/            the AI-written drafts reviewed in the solution videos
challenges/           the challenge briefs
examples/             small scripts used in the demos
CHECKLIST.md          the review checklist for AI-written scripts
CLAUDE.md             an example of standing instructions for a terminal AI agent
setup.sh              sets file ages; run after every git switch
```

### About `ai-drafts/`

These are the kind of scripts AI assistants write when asked for each challenge: plausible,
mostly working, with the mistakes the solution videos teach you to find. They're kept as files
because an AI gives a different answer each time you ask. When you do a challenge, use your own
AI's answer, and compare it with the draft afterwards. **Don't run the drafts on anything you care
about**: finding out why is the point of the solution videos.

The data is made up. IP addresses are from the ranges reserved for documentation, and the names
and email addresses are invented.
