#!/usr/bin/env bash
# 003: Comments
#
# Everything from a `#` to the end of the line is a comment, as long as the
# `#` starts a word. Inside quotes, or in the middle of a word, it is just a
# character.
#
# Run: ./run 3

# This whole line is a comment.
echo "one"   # a comment after a command
echo "a # inside quotes is printed"
echo issue#42 is not a comment either
# echo "this line never runs"

# There is no block comment. Put a # on every line, as above.
