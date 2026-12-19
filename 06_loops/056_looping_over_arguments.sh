#!/usr/bin/env bash
# 056: Looping over the arguments
#
# A script's arguments are $1, $2 and so on, and "$@" is all of them, each
# kept whole. `for arg in "$@"` loops over them, and plain `for arg` (with no
# `in`) means the same. $# is how many there are. Section 7 does the same for
# functions.
#
# Run: ./run 56 one "two words" three
# verify: args one two three

echo "$# arguments"

for arg in "$@"; do
    echo "arg: $arg"
done

# Without "in ...", for loops over "$@".
n=0
for arg; do
    ((n++))
    echo "$n: $arg"
done

# for arg in $@; do   # PITFALL: unquoted, "two words" becomes two arguments

# TRY IT: ./run 56 '*' and ./run 56 with no arguments.
