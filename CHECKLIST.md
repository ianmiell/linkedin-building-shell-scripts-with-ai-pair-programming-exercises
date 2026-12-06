# Review checklist for AI-written shell scripts

Run through this before an AI-written script touches anything you care about. It collects the
checks from each chapter of the course.

1. **Context:** did you tell the AI the shell, OS and where it runs? Does the shebang match?
2. **Read it:** can you explain every line? If not, ask, then check the answer.
3. **Static checks:** `bash -n` and ShellCheck clean, or every warning understood.
4. **Inputs:** checks its arguments; usage message to stderr; works with no arguments, spaces in
   names, empty files and missing files. Takes explicit flags and arguments (`--days 30`), not
   free text it has to interpret.
5. **Outputs:** data on stdout, errors on stderr; exit 0 only on success. An `exit 0` (or no exit
   code) after a failure lies to whoever runs it: you, cron, CI, an agent. `--help` gives the
   usage, what each exit code means, and an example of the output. Output is easy to parse (one
   item per line, or JSON for `jq`), and long output can be limited.
6. **Safety:** strict mode; quoted variables (`$file` unquoted breaks on spaces); no
   `for f in $(ls)` or `$(find ...)` (use `for f in *` or `find -print0`); no `rm` or `mv` on a
   variable that hasn't been checked (`rm -rf "$DIR/"` with `DIR` empty); dry run by default for
   anything destructive, and a flag named for what it does (`--apply`); temp files cleaned up by a
   trap.
7. **Portability:** no GNU-only flags or Bash 4 features unless it says it needs them; tested where
   it will run.
8. **Repeatable:** safe to run twice; doesn't depend on the current directory (takes paths as
   arguments, checks that `cd` worked).
9. **Risk:** what's the worst it can do, as whom? Would you run it on the real server?

## The three quick checks

```
bash -n script.sh         # does it parse? (runs nothing)
shellcheck script.sh      # common mistakes: quoting, cd without a check, parsing ls
bash -x script.sh         # what actually ran, after expansion (on test data)
```

None of them tells you the script does the right thing. That's reading it, and testing it with
awkward input: no arguments, a missing file, an empty file, a filename with a space.
