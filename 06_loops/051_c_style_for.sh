#!/usr/bin/env bash
# 051: Counting with for (( ))
#
# `for ((start; condition; step))` is the C-style loop. Inside (( )) you are
# in arithmetic, like with $(( )): no $ is needed on variables, and < and >
# compare numbers.
#
# Run: ./run 51

for ((i = 1; i <= 3; i++)); do
    echo "i is $i"
done

# Any steps and conditions work.
for ((n = 10; n > 0; n -= 3)); do
    printf "%d " "$n"
done
echo

# Two variables at once, separated by commas.
for ((lo = 0, hi = 4; lo < hi; lo++, hi--)); do
    echo "lo=$lo hi=$hi"
done

# The end can be a variable.
count=4
total=0
for ((i = 1; i <= count; i++)); do
    ((total += i))
done
echo "1 + ... + $count = $total"

# for ((i = 0; i < 3; i++)) echo $i   # PITFALL: syntax error: the body still needs do ... done

# TRY IT: print the multiples of 7 below 50.
