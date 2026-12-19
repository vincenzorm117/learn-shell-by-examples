#!/usr/bin/env bash
# 108: Process substitution: <( )
#
# <(command) runs a command and gives its output a file name, such as
# /dev/fd/63. Use it where a program wants file names but you have commands,
# for example to compare two outputs. And done < <(command) feeds a loop from
# a command without the subshell a pipe would create.
#
# Run: ./run 108

echo <(true)        # the name bash made up, such as /dev/fd/63

diff <(printf '%s\n' a b c) <(printf '%s\n' a c) || true   # 2d1 / < b
# (diff fails when the inputs differ, and || true keeps going)

# Lines that are in both lists: comm needs two sorted files.
comm -12 <(printf '%s\n' pear apple fig | sort) <(printf '%s\n' fig kiwi apple | sort)
# apple, fig

# Counting in a loop that reads from a command.
count=0
while IFS= read -r line; do
    ((count++))
done < <(printf '%s\n' x y z)
echo "$count lines"   # 3 lines: a pipe into the loop would have left it at 0

# diff < (sort a) < (sort b)   # PITFALL: syntax error: no space is allowed between < and (

# TRY IT: wc -l <(printf '%s\n' a b) shows the made-up file name too.
