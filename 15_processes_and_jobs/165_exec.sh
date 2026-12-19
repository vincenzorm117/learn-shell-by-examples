#!/usr/bin/env bash
# 165: exec
#
# `exec cmd` replaces the shell with cmd: same pid, and nothing after the
# exec line runs. Wrapper scripts end this way. `exec` with only
# redirections changes where the rest of the script reads and writes, or
# opens a file on a numbered file descriptor that stays open.
#
# Run: ./run 165

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

# 1. Replacing the process. The subshell's pid stays the same after exec.
(
    echo "shell pid: $BASHPID"
    exec "$BASH" -c 'echo "after exec: $$"; echo "(the same number)"'
    echo "never printed"
)

# 2. Send all later output of a block to a log file.
(
    exec >"$dir/log.txt" 2>&1
    echo "this goes to the log"
    ls /no/such/folder   # the error goes there too
)
grep -c . "$dir/log.txt"   # 2: the log holds two lines

# 3. Open a file on descriptor 3, read from it bit by bit, then close it.
printf 'first\nsecond\nthird\n' >"$dir/data.txt"
exec 3<"$dir/data.txt"
read -r line <&3; echo "1: $line"   # 1: first
read -r line <&3; echo "2: $line"   # 2: second  (fd 3 remembers where it was)
exec 3<&-                           # close it

# The same for writing: open once, write many times.
exec 4>>"$dir/out.txt"
echo "one" >&4
echo "two" >&4
exec 4>&-
cat "$dir/out.txt"   # one, two

# exec ls; echo done   # PITFALL: "done" never prints: the shell is gone
# Note: the EXIT trap does not run after an exec that replaces the shell.

# TRY IT: run `exec bash` in your terminal: a fresh shell in the same window.
