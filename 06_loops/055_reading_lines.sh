#!/usr/bin/env bash
# 055: Reading lines with while read
#
# `while IFS= read -r line; do ... done < file` is the safe way to handle text
# one line at a time. IFS= keeps spaces at the ends of each line, and -r keeps
# backslashes as they are. The `|| [[ -n $line ]]` part handles a last line
# that has no newline after it.
#
# Run: ./run 55

dir=$(mktemp -d)
printf '  two spaces in front\na \\ backslash\nlast line, no newline' > "$dir/in.txt"

n=0
while IFS= read -r line || [[ -n $line ]]; do
    ((n++))
    echo "$n: [$line]"
done < "$dir/in.txt"        # < sends the file into the loop (lesson 098)

# Without IFS= and -r: the spaces and the backslash are lost.
while read line; do
    echo "plain read: [$line]"
done < "$dir/in.txt"        # and the last line is lost too

# read can split a line into fields.
while IFS=: read -r user shell; do
    echo "$user uses $shell"
done <<< $'ada:bash\nbob:zsh'   # <<< feeds a string as input (lesson 103)

rm -rf "$dir"

# for line in $(cat file); do   # PITFALL: loops over words, not lines

# TRY IT: add `-p "> "` and run `read -r -p "> " answer` at the prompt.
