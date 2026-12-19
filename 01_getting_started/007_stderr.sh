#!/usr/bin/env bash
# 007: Printing errors to stderr
#
# Every program has two output streams: stdout for its results and stderr for
# messages about problems. Both appear on your terminal, but a pipe or a
# redirect only catches stdout. `>&2` sends a command's output to stderr.
#
# Run: ./run 7

echo "this is a result"
echo "warning: this is a message about something" >&2

# TRY IT: run `./run 7 > out.txt`. Only the warning is shown, and out.txt
# holds only the result. Then delete out.txt.
