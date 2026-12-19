#!/usr/bin/env bash
# 138: Looping with shift
#
# `shift` drops $1 and moves the rest down: $2 becomes $1, and $# goes down
# by one. `while (($# > 0))` with a shift in the loop walks the arguments one
# at a time, and lets you take an extra one when an option needs a value.
# That is the basis of hand-written option parsing (lesson 141).
#
# Run: ./run 138 -v --name Ada file1 file2
# verify: args -v --name Ada file1 file2

# In a function, shift moves the function's own arguments, so the script's
# "$@" is still whole afterwards.
walk() {
    while (($# > 0)); do
        echo "looking at [$1], $# left"
        shift
    done
    echo "the loop ends with $# left"
}
walk "$@"

# The same loop, now doing something with the words.
parse() {
    local verbose=no name=nobody
    local files=()
    while (($# > 0)); do
        case $1 in
            -v) verbose=yes ;;
            --name)
                name=$2
                shift                  # the extra shift eats the value
                ;;
            *) files+=("$1") ;;
        esac
        shift
    done
    echo "verbose=$verbose name=$name files=${files[*]}"
}
parse "$@"
parse a b -v

# shift N drops N at once; it fails (and shifts nothing) if there are fewer.
set -- one two three              # set -- replaces the arguments: handy for tests
shift 2
echo "after shift 2: $*"          # three
shift 5 || echo "shift 5 failed: only $# left"

# while [[ -n $1 ]]; do ... shift; done   # PITFALL: stops early at an empty argument, such as ''

# TRY IT: run `./run 138 --name` with no name after it. What does parse do?
# How could it report an error instead?
