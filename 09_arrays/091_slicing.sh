#!/usr/bin/env bash
# 091: Slices of an array
#
# "${a[@]:start:count}" gives count elements beginning at position start,
# just like a substring (lesson 073). Leave out count to go to the end. A
# negative start counts from the end.
#
# Run: ./run 91

letters=(a b c d e)
echo "${letters[@]:1:2}"      # b c
echo "${letters[@]:3}"        # d e
echo "${letters[@]: -2}"      # d e: the last two (note the space)
echo "${letters[@]:0:${#letters[@]}-1}"   # a b c d: all but the last

# A slice is a list of words, so it can make a new array.
rest=("${letters[@]:1}")
echo "${#rest[@]} left"       # 4 left

# Slicing the arguments works the same way: "${@:2}" is all but the first.
show() {
    echo "first: $1, the rest: ${*:2}"
}
show x y z                    # first: x, the rest: y z

# TRY IT: print the middle three letters.
