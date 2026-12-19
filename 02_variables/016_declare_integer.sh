#!/usr/bin/env bash
# 016: Integer variables
#
# `declare -i` marks a variable as an integer: whatever you assign to it is
# worked out as arithmetic first. Without it, + is just a character. It is
# rare in scripts, since $(( )) (lesson 029) is clearer, but it explains
# surprises like += appending text.
#
# Run: ./run 16

declare -i total
total=2+3
echo "total: $total"   # 5
total+=10
echo "total: $total"   # 15: += adds

plain=2+3
echo "plain: $plain"   # 2+3: just text
plain+=10
echo "plain: $plain"   # 2+310: += appends text to a plain variable

declare -i n=hello     # a word is read as a variable name...
echo "n: $n"           # 0: ...and hello is not set, so it counts as 0

# declare -p shows a variable along with its attributes (-i, -r, -x...).
declare -p total plain  # declare -i total="15", then declare -- plain="2+310"

# TRY IT: declare -i x, then assign x="7 / 2". What do you get, and why?
