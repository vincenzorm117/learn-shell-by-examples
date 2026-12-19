#!/usr/bin/env bash
# 049: for over a list of words
#
# `for name in words...; do ...; done` runs the body once per word, with the
# variable set to that word. The list is split and expanded like any command
# line, so quote a value with spaces to keep it as one item.
#
# Run: ./run 49

for fruit in apple pear plum; do
    echo "I like $fruit"
done

# Quotes make one item out of several words.
for city in "New York" Paris "Rio de Janeiro"; do
    echo "city: $city"
done

# An unquoted variable is split into words.
colors="red green blue"
for color in $colors; do
    echo "color: $color"
done

# Quoted, it is one item.
for color in "$colors"; do
    echo "all at once: $color"
done

# The variable keeps its last value after the loop.
echo "after the loop, fruit is $fruit"

# TRY IT: set colors="red  *  blue" and run it again. What does * turn into?
