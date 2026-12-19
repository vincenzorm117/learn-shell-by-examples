#!/usr/bin/env bash
# 111: Pipes
#
# `a | b` runs a and b at the same time and connects a's stdout to b's stdin.
# Small tools that each do one job become powerful when chained. Only stdout
# goes through the pipe: stderr still goes to the terminal. The tools used
# here (sort, head, grep, tr, wc) each get a lesson later in this section.
#
# Run: ./run 111

printf '%s\n' pear apple fig | sort          # apple, fig, pear
printf '%s\n' pear apple fig | sort | head -n 1   # apple

# A long pipeline can be split across lines: end a line with the |.
printf '%s\n' one two three four |
    grep o |
    tr 'a-z' 'A-Z'                           # ONE, TWO, FOUR

# The error message skips the pipe, so `wc -l` only counts one line.
{ echo "a result"; echo "a warning" >&2; } | wc -l

# 2>&1 first joins stderr to stdout, so both lines go down the pipe.
{ echo "a result"; echo "a warning" >&2; } 2>&1 | wc -l

# Each part of a pipeline runs in its own subshell, so a variable set there
# is gone afterwards.
count=0
printf '%s\n' a b c | while read -r line; do count=$((count + 1)); done
echo "count is still $count"

# TRY IT: add `| tr -d ' '` after the wc commands. On macOS, wc pads its
# number with spaces; this removes them.
