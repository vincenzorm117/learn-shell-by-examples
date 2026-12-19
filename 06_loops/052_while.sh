#!/usr/bin/env bash
# 052: while
#
# `while command; do ...; done` repeats as long as the command succeeds. Like
# `if`, it runs a command and looks at its status, so any test works: (( )),
# [[ ]], or a real command.
#
# Run: ./run 52

n=1
while ((n <= 3)); do
    echo "n is $n"
    ((n++))
done

# Halve a number until it reaches 1.
x=40
steps=0
while ((x > 1)); do
    ((x /= 2))
    ((steps++))
done
echo "40 halves to 1 in $steps steps"

# Grow a string until it is long enough.
bar=""
while [[ ${#bar} -lt 5 ]]; do   # ${#bar} is the length of bar
    bar+="#"
done
echo "bar: $bar"

# while true; do echo hi; done   # PITFALL: never stops; press Ctrl-C (break ends a loop: lesson 054)

# TRY IT: count how many times you can double 1 before it passes 1000.
