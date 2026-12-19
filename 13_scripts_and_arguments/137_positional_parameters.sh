#!/usr/bin/env bash
# 137: A script's arguments
#
# A script gets its arguments the same way a function does: $1, $2 and so on,
# $# for how many, and "$@" for all of them, each kept whole. $0 is how the
# script was started (its path). Past $9, write the number in braces: ${10}.
# Always quote "$@": it is the only form that keeps "two words" together.
#
# Run: ./run 137 apple "two words" cherry
# verify: args apple pear cherry

echo "script: $0"
echo "name only: ${0##*/}"
echo "count: $#"
echo "first: ${1:-(none)}"
echo "second: ${2:-(none)}"

echo "--- \"\$@\": one line per argument, spaces kept"
for arg in "$@"; do
    echo "[$arg]"
done

echo "--- \$*: all of them in one string"
echo "all: $*"

# ${!#} is "the parameter whose number is $#": the last one. With no
# arguments, that is $0, so check first.
if (($# > 0)); then
    echo "the last one: ${!#}"
fi

# Copy them into an array to keep them, or to pick by index.
args=("$@")
echo "the array has ${#args[@]} items"

# for arg in $@; do   # PITFALL: unquoted, "two words" is split into two arguments

# TRY IT: run `./run 137 "a b" c` and then `./run 137`. Change "$@" to $@
# in the loop and run the first one again.
