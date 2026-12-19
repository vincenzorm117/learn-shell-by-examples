#!/usr/bin/env bash
# 021: Word splitting
#
# After an unquoted $var is replaced by its value, the shell splits that value
# into separate words at spaces, tabs and newlines. Each word becomes its own
# argument, and empty words vanish. Inside double quotes there is no splitting.
#
# printf '[%s]\n' prints each argument in brackets, on a line of its own, so
# you can see the words.
#
# Run: ./run 21

words="one   two three"
printf '[%s]\n' $words       # [one] [two] [three]
printf '[%s]\n' "$words"     # [one   two three]

file="my notes.txt"
printf '[%s]\n' $file        # [my] [notes.txt]: two names, neither one right
printf '[%s]\n' "$file"      # [my notes.txt]

empty=""
printf '[%s]\n' x $empty y   # [x] [y]: the empty value vanished
printf '[%s]\n' x "$empty" y # [x] [] [y]

# Splitting happens on the *result* of an expansion, never on what you type:
# the quotes you write yourself are always respected.
printf '[%s]\n' "a b" c      # [a b] [c]

# IFS holds the characters to split on: space, tab and newline by default.

# touch $file   # PITFALL: creates two files, "my" and "notes.txt"

# TRY IT: set words="  padded   text  " and print it with echo $words and
# echo "$words". Where did the spaces go?
