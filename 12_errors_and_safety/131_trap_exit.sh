#!/usr/bin/env bash
# 131: Cleaning up with trap EXIT
#
# `trap 'commands' EXIT` runs the commands when the script ends, however it
# ends: at the last line, at `exit`, at an error under set -e, or when killed
# by Ctrl-C or kill. It is the one reliable place to delete temporary files.
# Pair it with mktemp, which makes a new file or folder (-d) with a random,
# unused name, and prints the name.
#
# Run: ./run 131

# The pattern: make the folder, set the trap straight away, then work.
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
echo "working in a scratch folder"
echo "data" >"$dir/notes.txt"
# No rm at the end: the trap does it.

# Show that the trap runs even after a failure. The subshell gets its own
# EXIT trap, and prints the folder it made so we can look afterwards.
scratch=$(
    set -e
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"; echo "  trap: removed the folder" >&2' EXIT
    echo "$tmp"
    false                       # set -e stops the subshell here
    echo "never printed" >&2
)
echo "the subshell ended with status $?"
if [[ -e $scratch ]]; then echo "the folder is still there"; else echo "the folder is gone"; fi

# A single quoted trap is expanded when it RUNS, so it sees later values.
( name="first"; trap 'echo "  at exit, name is $name"' EXIT; name="second" )

# One EXIT trap per shell: a second `trap ... EXIT` replaces the first.
# Collect several clean-up steps in one function instead.
(
    cleanup() {
        echo "  step 1"
        echo "  step 2"
    }
    trap cleanup EXIT
)

# A name made of the date or $$ can be guessed by another user, who can
# create it first. mktemp's random name cannot. To choose the start of the
# name, use a template ending in XXXXXX; this form works on Linux and macOS:
named=$(mktemp "${TMPDIR:-/tmp}/lesson131.XXXXXX")
echo "made a file whose name starts with lesson131."
rm -f "$named"

# trap "rm -rf $dir" EXIT   # PITFALL: double quotes expand $dir now, unquoted: a folder name with a space removes the wrong paths

# TRY IT: add `sleep 30` at the end, run the lesson and press Ctrl-C. Check
# that the folder was removed anyway (print "$dir" first, to know its name).
