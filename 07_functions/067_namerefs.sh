#!/usr/bin/env bash
# 067: Returning values through a nameref
#
# `local -n ref=$1` (or declare -n) makes ref a second name for the variable
# whose name is in $1. Setting ref sets that variable. A function can fill in
# a variable that the caller names, without a $( ) copy of the shell.
#
# Run: ./run 67

set_answer() {
    local -n out=$1      # out now stands for the variable named in $1
    out=42
}
set_answer result
echo "result is $result"

# Useful when a function makes two values.
split_name() {
    local -n first_ref=$2 last_ref=$3
    first_ref=${1%% *}       # everything before the first space
    last_ref=${1#* }         # everything after it
}
split_name "Grace Hopper" first last
echo "first: $first, last: $last"

# A nameref can read, too.
shout_var() {
    local -n value=$1
    echo "$1 holds ${value^^}"   # ^^ makes it all capitals
}
greeting="hello"
shout_var greeting

# set_answer out   # PITFALL: "circular name reference" warnings: the nameref is called out too

# TRY IT: call set_answer with a variable that already has a value.
