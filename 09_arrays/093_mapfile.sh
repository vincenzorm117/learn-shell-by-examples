#!/usr/bin/env bash
# 093: Reading lines into an array with mapfile
#
# mapfile -t name reads every line of stdin into an array, one line per
# element. -t removes the newline from each line. readarray is another name
# for the same command. It is the quickest correct way to load a file.
#
# Run: ./run 93

dir=$(mktemp -d)
printf '%s\n' "first line" "  second, indented" "third" >"$dir/lines.txt"

mapfile -t lines <"$dir/lines.txt"
echo "${#lines[@]} lines"           # 3 lines
echo "[${lines[1]}]"                # [  second, indented]: spaces kept

# From a command, use < <( ), process substitution (lesson 108).
mapfile -t sorted < <(sort -r "$dir/lines.txt")
echo "first in reverse order: ${sorted[0]}"   # first in reverse order: third

# -n N reads at most N lines, -s N skips the first N.
mapfile -t -s 1 -n 1 middle <"$dir/lines.txt"
echo "[${middle[0]}]"               # [  second, indented]

rm -rf "$dir"

# sort "$dir/lines.txt" | mapfile -t sorted   # PITFALL: sorted stays empty: in a pipeline, mapfile runs in a subshell

# TRY IT: leave out -t and print "[${lines[0]}]". Where does the ] end up?
