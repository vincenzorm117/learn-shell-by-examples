#!/usr/bin/env bash
# 040: [[ ]] is the safer test
#
# [[ ]] is bash syntax, not a command, so bash knows the variables inside are
# single values: they are not split into words or expanded as globs, and an
# empty one does not vanish. It also allows && and || inside. In bash
# scripts, prefer [[ ]]; use [ ] only when a script must run in plain sh.
#
# Run: ./run 40

empty=""
if [[ $empty = "" ]]; then          # no quotes needed on the left
    echo "[[ ]]: the variable is empty"
fi

two_words="hello world"
if [[ $two_words = "hello world" ]]; then
    echo "[[ ]]: a value with a space is one value"
fi
# [ $two_words = "hello world" ]   # PITFALL: "too many arguments": [ sees hello, world, =, ...

# && and || can go inside [[ ]].
age=30
if [[ $age -ge 18 && $age -lt 65 ]]; then
    echo "working age"
fi

# With [ ], you need two commands joined by && outside the brackets.
if [ "$age" -ge 18 ] && [ "$age" -lt 65 ]; then
    echo "working age, the [ ] way"
fi

# TRY IT: put a * in two_words ("a*") and compare [[ $two_words = "a*" ]]
# with [ $two_words = "a*" ] in a folder that has files starting with a.
