#!/usr/bin/env bash
# 123: xargs, and file names with spaces
#
# xargs reads words from stdin and runs a command with them as arguments.
# -n N passes at most N per run; -I {} runs once per line, putting the line
# where {} is. Plain xargs splits on spaces, which breaks names with spaces.
# The safe pair is find -print0 | xargs -0: every name ends with a NUL byte,
# the one character a file name cannot contain. find -exec ... {} + is safe too.
#
# Run: ./run 123

printf '%s\n' a b c | xargs echo            # a b c: one echo, three arguments
printf '%s\n' a b c d e | xargs -n 2 echo   # a b / c d / e
printf '%s\n' ada grace | xargs -I {} echo "hello, {}!"

dir=$(mktemp -d)
cd "$dir" || exit 1
touch "plain.txt" "my notes.txt"

echo "--- plain xargs breaks the name with a space"
find . -name '*.txt' | xargs ls 2>&1 | sort   # "./my" and "notes.txt" are not found

echo "--- -print0 and -0: safe"
find . -name '*.txt' -print0 | xargs -0 ls | sort

echo "--- -exec {} +: also safe, no xargs needed"
find . -name '*.txt' -exec ls {} + | sort

echo "--- reading NUL-separated names in a loop"
# read -d '' reads up to a NUL instead of a newline; sort -z sorts such names.
find . -name '*.txt' -print0 | sort -z | while IFS= read -r -d '' name; do
    echo "found [$name]"
done

# With no input, GNU xargs still runs the command once (macOS's does not).
# -r means "not if there is no input" on both.
printf '' | xargs -r echo "this never prints"

cd / && rm -rf "$dir"

# find . -name '*.txt' | xargs rm   # PITFALL: "my notes.txt" becomes "./my" and "notes.txt": the wrong files, or none, are removed

# TRY IT: run printf '%s\n' 1 2 3 4 | xargs -P 2 -n 1 sh -c 'sleep 1; echo $0'
# and time it: -P runs that many commands at once.
