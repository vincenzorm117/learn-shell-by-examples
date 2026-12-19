#!/usr/bin/env bash
# 171: How bash finds a command
#
# For a command name, bash tries in order: an alias, a keyword (if, for), a
# function, a builtin (cd, echo), and only then a file, by searching each
# folder in $PATH from left to right. `type` tells you which one wins.
# `command -v` prints what would run, and is the portable way to ask "is
# this installed?". bash remembers the paths it found in a table: `hash`.
#
# Run: ./run 171

type if echo ls
# if is a shell keyword
# echo is a shell builtin
# ls is /bin/ls          (or /usr/bin/ls)
type -t if             # keyword: -t prints only the kind
greet() { echo hi; }
type -t greet          # function
type -a echo           # -a lists every match: the builtin, then /bin/echo and so on

command -v ls          # /bin/ls  (the place differs between systems)
if command -v no-such-tool >/dev/null; then
    echo "found it"
else
    echo "no-such-tool is not installed"
fi

# PATH is a list of folders separated by colons.
tr ':' '\n' <<<"$PATH" | head -n 3   # your first three folders

# Put your own folder first, and your script wins over the system's.
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
printf '#!/bin/sh\necho "my own ls"\n' >"$dir/ls"
chmod +x "$dir/ls"
PATH=$dir:$PATH
hash -r     # forget remembered paths (bash already remembered /bin/ls above)
ls          # my own ls
type -P ls  # the file that would run: .../ls in the temp folder

# Note: a folder added at the end of PATH loses to every folder before it.
# PATH=~/bin:PATH   # PITFALL: missing $, so PATH becomes "~/bin:PATH" and
#                   # almost every command is "command not found"

# TRY IT: run `type cd` and `type -a python3` in your terminal.
