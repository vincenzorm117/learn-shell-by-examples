#!/usr/bin/env bash
# 006: When echo surprises you
#
# echo treats some first arguments as options: -n (no newline) and -e (read
# backslash escapes). So echo cannot reliably print text that starts with a
# dash, and whether it reads \n differs between shells. printf '%s\n' always
# prints its argument exactly, which is why scripts often prefer it.
#
# Run: ./run 6

echo -n "no newline here"
echo " <- still on the same line"

echo 'a\tb'      # bash's echo prints the backslash as is...
echo -e 'a\tb'   # ...unless you ask for escapes

text="-n"
echo "$text"              # prints nothing: echo took it as an option
printf '%s\n' "$text"     # prints -n

# TRY IT: run `sh 01_getting_started/006_echo_pitfalls.sh` on macOS and compare
# how a different shell's echo treats 'a\tb'.
