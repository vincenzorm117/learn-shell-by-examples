#!/usr/bin/env bash
# 026: Command substitution
#
# $(command) runs the command and is replaced by what it printed, with any
# newlines at the end removed. That is how you put a command's output into a
# variable or an argument. The same rules apply as for $var: quote it, or the
# output is split and globbed.
#
# Run: ./run 26

kernel=$(uname -s)
echo "This system runs $kernel"     # Darwin on macOS, Linux on Linux

echo "Today is $(date +%A)"         # the day of the week

text=$(printf 'one\ntwo\n\n\n')
echo "[$text]"                      # [one, a newline, two]: the final newlines are gone

# It can be nested, and quotes inside it start afresh.
echo "outer $(echo "inner $(echo deepest)")"

printf '[%s]\n' $(echo "a b")       # [a] [b]: split, as it was unquoted
printf '[%s]\n' "$(echo "a b")"     # [a b]

# The status of an assignment from $( ) is the status of the command.
result=$(false)
echo "status: $?"                   # 1

old=`echo backticks`                # the old form; $( ) nests more easily
echo "$old"

# files=$(ls); rm $files   # PITFALL: a file called "my notes.txt" becomes
#                          #   two names, "my" and "notes.txt"

# TRY IT: store $(ls) in a variable and print it with and without quotes.
