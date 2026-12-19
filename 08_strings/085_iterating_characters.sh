#!/usr/bin/env bash
# 085: Going through a string character by character
#
# There is no "for each character" loop. Count with an arithmetic for loop and
# take one character at a time with ${s:i:1}. It is slow for long text, so for
# big files reach for tools like tr, sed or awk (section 11).
#
# Run: ./run 85

word="bash"
for ((i = 0; i < ${#word}; i++)); do
    echo "$i: ${word:i:1}"
done

# Reversing a string.
reversed=""
for ((i = ${#word} - 1; i >= 0; i--)); do
    reversed+=${word:i:1}
done
echo "$reversed"                       # hsab

# Counting one character, without a loop: delete everything else.
text="mississippi"
only_s=${text//[!s]/}
echo "s appears ${#only_s} times"      # s appears 4 times

# for c in $word; do echo "$c"; done   # PITFALL: prints "bash" once: a for loop splits words, not characters

# TRY IT: print the word with a space between letters: b a s h
