#!/usr/bin/env bash
# 066: Capturing output with $( )
#
# The usual way to get a value out of a function is to print it, and let the
# caller catch the output with $( ). Trailing newlines are removed. The
# function runs in a copy of the shell, so variables it sets do not come back.
#
# Run: ./run 66

add() {
    echo $(($1 + $2))
}
sum=$(add 2 3)
echo "sum is $sum"

upper_first() {
    local word=$1
    echo "${word^}"         # ^ makes the first letter a capital
}
echo "name: $(upper_first ada)"

# Both a value and a status: test the assignment directly.
lookup() {
    case $1 in
        ada) echo "Ada Lovelace" ;;
        *) return 1 ;;
    esac
}
if full=$(lookup ada); then echo "found: $full"; fi
if ! full=$(lookup bob); then echo "bob not found"; fi

# Changes inside $( ) are lost.
counter=0
bump() { ((counter++)); echo "bumped"; }
msg=$(bump)
echo "$msg, but counter is still $counter"

# echo "debug" inside add   # PITFALL: the debug text ends up in $sum too; send it to stderr with >&2

# TRY IT: call bump without $( ) and print counter again.
