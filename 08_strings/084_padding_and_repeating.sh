#!/usr/bin/env bash
# 084: Padding and repeating
#
# printf pads with spaces (lesson 005). For other characters, or to repeat a
# string, make the right number of spaces with printf -v and %*s, then replace
# each space with ${var// /...}. %*s takes its width from an argument.
#
# Run: ./run 84

printf '[%-8s]\n' "left"         # [left    ]
printf '[%8s]\n' "right"         # [   right]
printf '[%.3s]\n' "truncated"    # [tru]: a precision cuts a string short

# A line of 20 dashes.
printf -v line '%*s' 20 ''
echo "${line// /-}"              # --------------------

# Dot leaders, like a table of contents.
for item in Intro Strings Arrays; do
    printf -v dots '%*s' $((12 - ${#item})) ''
    echo "$item${dots// /.}3"
done

# Repeating a longer string: a loop is the clearest way.
out=""
for ((i = 0; i < 3; i++)); do
    out+="ab"
done
echo "$out"                      # ababab

# TRY IT: centre the word "title" in 21 columns, with = on both sides.
