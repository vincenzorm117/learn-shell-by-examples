#!/usr/bin/env bash
# 143: Reading from files or stdin
#
# Good command-line tools read the files they are given, or stdin when given
# none, so they work both as `tool file.txt` and in a pipeline. Two easy
# ways: `cat "$@"` (with no file names, cat reads stdin), and "${1:--}",
# which is the first argument or "-", the usual name for stdin.
#
# Run: ./run 143 some_file.txt     or:  printf 'a\nb\n' | ./run 143
# verify: stdin first line\nsecond line\n

# Nothing piped in and no files? Then we would wait for the keyboard: say so.
if (($# == 0)) && [[ -t 0 ]]; then
    echo "(reading from the keyboard: end with Ctrl-D)" >&2
fi

number_lines() {
    local n=0 line
    while IFS= read -r line; do
        n=$((n + 1))
        printf '%3d  %s\n' "$n" "$line"
    done
}

# The script's job: number the lines of all its files, or of stdin.
cat -- "$@" | number_lines

# For one input, "${1:--}" is the file, or - for stdin. cat, sort, grep, awk
# and sed all read stdin when given -, but not every tool: macOS head does not.
sorted() {
    sort -- "${1:--}"
}
echo "--- sorted, from stdin"
printf 'pear\napple\n' | sorted
echo "--- sorted, from a file"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
printf 'plum\nfig\n' >"$dir/fruit.txt"
sorted "$dir/fruit.txt"

# Another way for one input: if a file was named, make it the script's stdin.
#   if (($# > 0)); then exec <"$1"; fi
# After this, every command that reads stdin reads the file.

# cat $@ | number_lines   # PITFALL: unquoted, a file name with a space becomes two names

# TRY IT: from the top folder, run `./run 143 01_getting_started/001_hello_world.sh`,
# then `ls | ./run 143`.
