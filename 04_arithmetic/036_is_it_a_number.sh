#!/usr/bin/env bash
# 036: Is it a number?
#
# $(( )) treats any word as a variable name, and an empty or unknown one as 0.
# So text from a user or a file can give a silent wrong answer, an error that
# stops the script, or worse. Check it first. A regular expression test with
# [[ =~ ]] (lesson 082) does it in one line.
#
# Run: ./run 36

# A function (lesson 060) so we can try several inputs. $1 is its argument.
# The pattern means: from start (^) to end ($), one or more digits [0-9]+.
check() {
    if [[ $1 =~ ^[0-9]+$ ]]; then
        echo "[$1] is a number; plus one is $(( 10#$1 + 1 ))"
    else
        echo "[$1] is not a number"
    fi
}

check 42
check 009        # leading zeros are fine, thanks to 10# (lesson 034)
check -7         # not allowed: the pattern has no minus sign. ^-?[0-9]+$
                 #   would allow one, but then 10# fails on it (lesson 034)
check 3.5
check ""
check "12abc"
check " 5"

# Why it matters: these all run without complaint.
input=""
echo $(( input + 1 ))    # 1: empty counts as 0
input="width"
width=40
echo $(( input + 1 ))    # 41: the text was used as a variable name

# input='x[$(date >&2)]'; echo $(( input ))   # PITFALL: runs the date command!
#                                             #   Never do arithmetic on
#                                             #   unchecked input.

# TRY IT: change the pattern so that it accepts only numbers from 0 to 999.
