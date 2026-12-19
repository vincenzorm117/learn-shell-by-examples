#!/usr/bin/env bash
# 106: Opening files with exec
#
# exec with only redirections opens files for the rest of the script. exec 3>
# file opens descriptor 3 for writing, exec 3< file for reading, and exec 3>&-
# closes it. This saves reopening a file for every line, and lets a loop read
# from two files at once.
#
# Run: ./run 106

dir=$(mktemp -d)

exec 3>"$dir/log.txt"       # open descriptor 3 for writing
echo "line one" >&3
echo "line two" >&3
exec 3>&-                   # close it
cat "$dir/log.txt"          # line one, line two

exec 4<"$dir/log.txt"       # open descriptor 4 for reading
read -r first <&4
read -r second <&4          # each read goes on where the last one stopped
exec 4<&-
echo "$first / $second"     # line one / line two

# Two files side by side, one descriptor each.
printf '%s\n' ada bob carol >"$dir/names.txt"
printf '%s\n' 36 41 29 >"$dir/ages.txt"
while IFS= read -r name <&3 && IFS= read -r age <&4; do
    echo "$name is $age"
done 3<"$dir/names.txt" 4<"$dir/ages.txt"

rm -rf "$dir"

# TRY IT: exec {log}>file makes bash pick a free descriptor number and store
# it in $log. Write to it with >&"$log".
