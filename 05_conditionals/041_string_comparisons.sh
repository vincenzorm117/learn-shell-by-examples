#!/usr/bin/env bash
# 041: Comparing strings
#
# Inside [[ ]]: = (or ==) and != compare text, < and > compare in sort order,
# -z is true for an empty string and -n for a non-empty one. An unquoted
# right side of == is a glob pattern, so [[ $f == *.txt ]] checks an ending.
# Quote the right side when you mean the text itself.
#
# Run: ./run 41

a="apple"
b="banana"

[[ $a == "apple" ]] && echo "a is apple"     # && runs the echo only on success (lesson 044)
[[ $a != "$b" ]] && echo "a is not b"
[[ $a < $b ]] && echo "apple sorts before banana"

empty=""
[[ -z $empty ]] && echo "empty is empty (-z)"
[[ -n $a ]] && echo "a is not empty (-n)"

# Pattern matching: * is any text, ? is one character, [...] is one of a set.
file="report.txt"
[[ $file == *.txt ]] && echo "$file ends in .txt"
[[ $file == r?port.* ]] && echo "$file matches r?port.*"
[[ $file == [a-m]* ]] || echo "$file does not start with a-m"

# Quoted, the * is just a star.
star="*.txt"
[[ $file == "$star" ]] || echo "quoted: $file is not literally *.txt"
[[ $file == $star ]] && echo "unquoted: $file matches the pattern in \$star"

# [ $a < $b ]   # PITFALL: in [ ], < is a redirect: it tries to read a file named banana

# TRY IT: does "Zebra" sort before "apple"? Guess, then check with [[ ]].
