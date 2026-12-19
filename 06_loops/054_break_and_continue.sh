#!/usr/bin/env bash
# 054: break and continue
#
# `break` leaves the loop at once. `continue` skips the rest of this pass and
# starts the next one. In nested loops, `break 2` and `continue 2` act on the
# loop around the current one.
#
# Run: ./run 54

for n in 1 2 3 4 5 6; do
    if ((n % 2 == 0)); then
        continue        # skip the even numbers
    fi
    if ((n > 4)); then
        break           # stop altogether
    fi
    echo "odd: $n"
done

# An endless loop that ends with break.
count=0
while true; do
    ((count++))
    ((count == 3)) && break
done
echo "count stopped at $count"

# break 2: find the first pair that adds up to 7, then leave both loops.
for a in 1 2 3 4; do
    for b in 1 2 3 4; do
        if ((a + b == 7)); then
            echo "found $a + $b"
            break 2
        fi
    done
done
echo "a is $a, b is $b"

# TRY IT: change break 2 to break. How many pairs are found now?
