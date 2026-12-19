#!/usr/bin/env bash
# 062: shift
#
# `shift` drops $1 and moves the others down: $2 becomes $1, and $# goes down
# by one. `shift N` drops N. It is the usual way to take the first few
# arguments off and then handle "the rest" with "$@".
#
# Run: ./run 62

tag() {
    local label=$1   # local: lesson 065
    shift
    for item in "$@"; do
        echo "$label: $item"
    done
}
tag fruit apple pear

# A loop that eats one argument at a time.
eat() {
    while (($# > 0)); do
        echo "took $1, $(($# - 1)) left"
        shift
    done
}
eat a b c

two_off() {
    shift 2
    echo "after shift 2: $*"
}
two_off x y z w

# shift with nothing left fails, and changes nothing.
empty() {
    shift || echo "shift failed: no arguments"
}
empty

# TRY IT: call two_off with a single argument. What does shift 2 do then?
