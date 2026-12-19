#!/usr/bin/env bash
# 042: Comparing numbers
#
# For numbers, [[ ]] and [ ] use -eq -ne -lt -le -gt -ge. The < and >
# operators compare text, which gives wrong answers for numbers. (( )) is
# usually nicer: it does arithmetic, so the usual < > == work there, and
# variables need no $.
#
# Run: ./run 42

x=10
y=9

[[ $x -gt $y ]] && echo "-gt: $x is greater than $y"
[[ $x > $y ]] || echo "> in [[ ]]: \"10\" sorts before \"9\", like words do"

if ((x > y)); then
    echo "(( )): $x is greater than $y"
fi

((x == 10)) && echo "(( )): x is 10"
((x != y)) && echo "(( )): x is not y"
((x >= 10 && y <= 9)) && echo "(( )): && works inside too"

# (( )) also succeeds for any non-zero result, and fails for 0.
count=0
((count)) || echo "count is 0, so ((count)) fails"

# [[ $x -gt ten ]]   # PITFALL: bash treats "ten" as a variable name, which is unset, so 0: no error, wrong answer

# TRY IT: set y=10 and try -ge, -le and -eq.
