#!/usr/bin/env bash
# 105: Reading a file line by line, safely
#
# The safe loop is: while IFS= read -r line || [[ -n $line ]]. IFS= keeps
# spaces at the ends of the line, -r keeps backslashes, and the || part
# handles a last line that has no newline after it: read fails there, but
# still fills $line.
#
# Run: ./run 105

dir=$(mktemp -d)
printf '  indented\nback\\slash\nno newline at the end' >"$dir/input.txt"

while IFS= read -r line || [[ -n $line ]]; do
    echo "[$line]"
done <"$dir/input.txt"
# [  indented], [back\slash], [no newline at the end]

echo "--- without the safety parts:"
while read line; do
    echo "[$line]"
done <"$dir/input.txt"
# [indented], [backslash], and the last line is lost

# Redirecting the loop (not piping into it) keeps variables set inside it.
count=0
while IFS= read -r line || [[ -n $line ]]; do
    ((count++))
done <"$dir/input.txt"
echo "$count lines"     # 3 lines

rm -rf "$dir"

# cat file | while read -r line; do ((count++)); done   # PITFALL: count is unchanged afterwards: the loop ran in a subshell
# for line in $(cat file); do ...   # PITFALL: loops over words, not lines

# TRY IT: give a second variable to read: while IFS= read -r first rest. Why
# does IFS= now stop it from splitting?
