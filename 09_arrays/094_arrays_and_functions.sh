#!/usr/bin/env bash
# 094: Passing arrays to functions
#
# You cannot pass an array itself, only strings. Two ways around that: pass
# the elements with "${a[@]}" and read them back as "$@", or pass the array's
# NAME and use a nameref (local -n) to reach it. A nameref also lets the
# function change the caller's array.
#
# Run: ./run 94

# 1. By value: the function receives copies of the elements.
count_args() {
    echo "got $# items, the first is $1"
}
files=("a b.txt" "c.txt")
count_args "${files[@]}"      # got 2 items, the first is a b.txt

# 2. By name: the function works on the caller's array itself.
add_item() {
    local -n target=$1        # target is now another name for that array
    target+=("$2")
}
add_item files "d e.txt"
echo "${#files[@]}"           # 3
echo "${files[2]}"            # d e.txt

# Returning an array works the same way: fill an array the caller names.
split_words() {
    local -n out=$1
    read -ra out <<<"$2"      # <<< feeds a string to stdin (lesson 103)
}
split_words words "to be or not"
echo "${#words[@]} words"     # 4 words

# count_args files   # PITFALL: "got 1 items, the first is files": it passes the word "files", not the array

# TRY IT: call add_item target x. A nameref cannot point to its own name, so
# bash warns "circular name reference": pick names for namerefs that callers will not use.
