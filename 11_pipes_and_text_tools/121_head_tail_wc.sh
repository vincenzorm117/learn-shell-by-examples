#!/usr/bin/env bash
# 121: head, tail and wc
#
# head -n N prints the first N lines, tail -n N the last N. tail -n +N starts
# at line N, which is how you skip a header. wc counts lines (-l), words (-w)
# and bytes (-c). On macOS, wc pads its number with spaces, so strip them
# before you compare or print the result.
#
# Run: ./run 121

lines() { seq 1 10; }    # seq prints the numbers 1 to 10, one per line

lines | head -n 3            # 1 2 3
lines | tail -n 2            # 9 10
lines | tail -n +9           # 9 10: from line 9 on
lines | head -n 5 | tail -n 1   # 5: line 5 alone

# Skip a header line.
printf 'name,age\nada,36\ngrace,45\n' | tail -n +2

echo "--- wc"
text='one two three
four five'
wc -l <<<"$text"                  # 2 (with spaces in front on macOS)
wc -w <<<"$text"                  # 5
count=$(wc -l <<<"$text")
echo "[$count]"                   # [2] on Linux, [       2] on macOS
count=$(wc -l <<<"$text" | tr -d ' ')
echo "[$count]"                   # [2] everywhere
echo "$(( $(wc -l <<<"$text") + 1 ))"   # arithmetic ignores the spaces: 3

# wc -l counts newline characters, so a last line without one is not counted.
printf 'a\nb' | wc -l | tr -d ' '   # 1

# With a file name, wc prints the name too. Read from stdin to get the bare number.
dir=$(mktemp -d)
printf 'x\ny\n' >"$dir/f.txt"
wc -l "$dir/f.txt" | awk '{ print $1 }'   # 2
wc -l <"$dir/f.txt" | tr -d ' '            # 2
rm -rf "$dir"

# lines | head -n -2   # PITFALL: "all but the last 2" is GNU only; macOS head says "illegal line count"

# TRY IT: tail -f follows a file as it grows (for logs). Try it on a file
# you append to from another terminal; stop it with Ctrl-C.
