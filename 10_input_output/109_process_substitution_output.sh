#!/usr/bin/env bash
# 109: Process substitution: >( )
#
# >(command) is the other direction: a file name that, when written to, feeds
# a command's stdin. With tee it sends one stream to several commands. The
# command runs in the background, so wait $! for it before using its results
# (this works for process substitution since bash 4.4).
#
# Run: ./run 109

dir=$(mktemp -d)

printf '%s\n' banana apple cherry > >(sort >"$dir/sorted.txt")
wait $!
cat "$dir/sorted.txt"           # apple, banana, cherry

# One stream, two destinations: the plain copy and an upper-case copy.
echo "hello" | tee >(tr a-z A-Z >"$dir/upper.txt") >"$dir/plain.txt"
wait $!
cat "$dir/plain.txt" "$dir/upper.txt"   # hello, HELLO

# Just the error messages, changed on their way to a file.
{ echo "out"; echo "err" >&2; } 2> >(sed 's/^/ERROR: /' >"$dir/errors.txt")
wait $!
cat "$dir/errors.txt"           # ERROR: err

rm -rf "$dir"

# (no wait $!)   # PITFALL: cat may run before sort has written the file: now and then it prints nothing

# TRY IT: remove the first wait $! and run the lesson a few times.
