#!/usr/bin/env bash
# 098: Redirecting output to a file, and input from one
#
# > file sends a command's stdout into a file, creating it or EMPTYING it
# first. >> file appends instead. < file makes the file the command's stdin.
# The redirection is done by the shell before the command starts; the
# command never knows.
#
# Run: ./run 98

dir=$(mktemp -d)    # a fresh scratch folder, deleted at the end

echo "first" >"$dir/notes.txt"
echo "second" >"$dir/notes.txt"    # replaces what was there
cat "$dir/notes.txt"               # second

echo "third" >>"$dir/notes.txt"    # adds to the end
cat "$dir/notes.txt"               # second, third

tr '[:lower:]' '[:upper:]' <"$dir/notes.txt"   # SECOND, THIRD: tr only reads stdin

: >"$dir/notes.txt"                # the usual way to empty a file
echo "[$(cat "$dir/notes.txt")]"   # []

rm -rf "$dir"

# sort notes.txt >notes.txt   # PITFALL: the shell empties notes.txt before sort starts: its contents are lost

# TRY IT: run `set -o noclobber` before the second echo. Now > refuses to
# overwrite an existing file; >| still forces it.
