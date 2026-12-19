#!/usr/bin/env bash
# 107: tee: save output and see it too
#
# tee copies its stdin to stdout AND to one or more files, like a T-shaped
# pipe fitting. It is how you keep a log of a command while still watching
# it. tee -a appends instead of overwriting.
#
# Run: ./run 107

dir=$(mktemp -d)

echo "hello" | tee "$dir/copy.txt"                # hello, on the screen...
cat "$dir/copy.txt"                               # ...and hello, in the file

printf '%s\n' b a c | tee "$dir/unsorted.txt" | sort   # a b c: tee passes it on
cat "$dir/unsorted.txt"                           # b a c: the file got it unsorted

echo "again" | tee -a "$dir/copy.txt" >/dev/null  # append, show nothing
cat "$dir/copy.txt"                               # hello, again

rm -rf "$dir"

# sudo echo x > /etc/file   # PITFALL: "Permission denied": the redirect is done by YOUR shell; use: echo x | sudo tee /etc/file

# TRY IT: give tee two file names and check that both get a copy.
