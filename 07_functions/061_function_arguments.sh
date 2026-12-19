#!/usr/bin/env bash
# 061: Function arguments
#
# A function gets its arguments the way a script does: $1, $2, ..., $# for
# how many, and "$@" for all of them, each one kept whole. Inside the
# function they hide the script's own arguments. $0 is still the script.
#
# Run: ./run 61

greet() {
    echo "Hello, $1! You gave me $# argument(s)."
}

greet Ada
greet "Grace Hopper" extra

show_all() {
    for arg in "$@"; do
        echo "  [$arg]"
    done
}
show_all one "two words" ""

# "$@" passes the arguments on unchanged; $* glues them into one.
count() { echo "$#"; }
forward() {
    count "$@"
    count "$*"
}
forward a "b c" d

# greet Grace Hopper   # PITFALL: prints "Hello, Grace!": unquoted, that is two arguments

# TRY IT: print ${10} in a function called with 10 arguments. What does $10 print?
