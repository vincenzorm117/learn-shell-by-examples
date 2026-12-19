#!/usr/bin/env bash
# 035: Decimals with awk and bc
#
# Bash has no decimal numbers at all. For them, hand the sum to another
# program. awk is everywhere, and its printf rounds as you ask. bc is a
# calculator that is often installed but missing on some minimal Linux
# systems, so prefer awk in scripts others will run. (More awk: lesson 117.)
#
# Run: ./run 35

echo $(( 10 / 4 ))                      # 2: bash drops the .5
awk 'BEGIN { print 10 / 4 }'            # 2.5

# Pass shell values in with -v name=value, never by pasting them into the code.
price=19.99 qty=3
awk -v p="$price" -v q="$qty" 'BEGIN { printf "%.2f\n", p * q }'   # 59.97

total=$(awk -v a=10 -v b=3 'BEGIN { printf "%.3f", a / b }')
echo "total: $total"                    # total: 3.333

# Comparing decimals: awk can set its exit status. exit 0 means true.
if awk -v t=37.5 'BEGIN { exit !(t > 37.2) }'; then
    echo "fever"
fi

# bc reads its sum from stdin, here through a pipe | (lesson 111). scale sets
# the number of decimals. command -v checks that bc exists (lesson 038 for if).
if command -v bc >/dev/null; then
    echo "scale=3; 10 / 3" | bc         # 3.333
else
    echo "bc is not installed here"
fi

# echo $(( 1.5 * 2 ))   # PITFALL: "syntax error: invalid arithmetic
#                       #   operator (error token is ".5 * 2")"

# TRY IT: convert 98.6 Fahrenheit to Celsius with awk: (f - 32) * 5 / 9.
