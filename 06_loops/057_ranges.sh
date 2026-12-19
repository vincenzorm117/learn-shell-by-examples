#!/usr/bin/env bash
# 057: Ranges: {1..n} and seq
#
# Brace expansion {1..5} writes out the numbers 1 2 3 4 5, and {a..e} the
# letters. It happens before variables are expanded, so {1..$n} does not
# work. For a range that ends in a variable, use for (( )) or the seq command.
#
# Run: ./run 57

for i in {1..5}; do printf "%s " "$i"; done
echo

echo {a..e}
echo {0..20..5}     # a step of 5
echo {05..10}       # zero-padded, because the start is
echo {3..1}         # counting down

n=4
echo {1..$n}        # prints {1..4}, not 1 2 3 4: braces come before $n

# What works with a variable:
for ((i = 1; i <= n; i++)); do printf "%s " "$i"; done
echo
for i in $(seq "$n"); do printf "%s " "$i"; done   # $( ): lesson 066
echo
seq 2 2 8           # seq FIRST STEP LAST, one number per line

# TRY IT: echo file{1..3}.txt and echo {x,y}{1,2}
