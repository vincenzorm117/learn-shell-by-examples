#!/usr/bin/env bash
# 070: Functions are commands
#
# Anything you can do with a command, you can do with a function: pipe its
# output, redirect it to a file, feed it input, run it with && and ||. Its
# own commands read the function's stdin and write to its stdout.
#
# Run: ./run 70

numbered() {
    local n=0 line
    while IFS= read -r line; do
        ((n++))
        echo "$n. $line"
    done
}

shopping() {
    echo "milk"
    echo "bread"
    echo "eggs"
}

shopping | numbered              # the pipe | sends output on (lesson 111)
shopping | sort | numbered       # with real commands too
numbered <<< "from a here-string"

# Redirect a function's output to a file.
dir=$(mktemp -d)
shopping > "$dir/list.txt"
echo "the file has $(wc -l < "$dir/list.txt" | tr -d ' ') lines"
rm -rf "$dir"

# A redirect can be part of the definition: every call writes to stderr.
warn() {
    echo "warning: $*"
} >&2
warn "this goes to stderr"

# TRY IT: run ./run 70 2>/dev/null. Which line is gone?
