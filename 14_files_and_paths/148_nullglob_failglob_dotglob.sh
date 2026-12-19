#!/usr/bin/env bash
# 148: When a glob matches nothing
#
# A glob that matches no file is left as it is, so a loop over *.log runs once
# with the literal text "*.log". `shopt -s nullglob` makes it expand to
# nothing instead, and `shopt -s failglob` makes it an error. `dotglob` lets
# * match names that start with a dot, which it skips by default.
#
# Run: ./run 148

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1
touch notes.txt todo.txt .config

for f in *.log; do echo "found: $f"; done   # found: *.log  (not a file!)

shopt -s nullglob
for f in *.log; do echo "found: $f"; done   # prints nothing
logs=(*.log)
echo "${#logs[@]} log files"                # 0 log files
shopt -u nullglob                           # -u turns an option off again

# failglob stops the whole command, and in a script the whole script, so try
# it in a subshell: ( ... ) runs in a copy of the shell (lesson 161).
(shopt -s failglob; echo *.log) || echo "failglob: the echo never ran"
# The subshell prints an error first: "...: line 26: no match: *.log"

echo *              # notes.txt todo.txt
shopt -s dotglob
echo *              # .config notes.txt todo.txt  (never . or ..)
shopt -u dotglob

# rm *.bak   # PITFALL: with no .bak files, rm is asked to delete a file
#            # literally named "*.bak" and prints "No such file or directory"

# TRY IT: run `shopt` with no arguments to see every option and its state.
