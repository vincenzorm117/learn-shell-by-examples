#!/usr/bin/env bash
# 022: Unquoted values are globbed too
#
# A word with *, ? or [...] in it is a pattern, and the shell replaces it with
# the matching file names, sorted. This also happens to the result of an
# unquoted $var, after word splitting. If nothing matches, the pattern is left
# as it is.
#
# Run: ./run 22

dir=$(mktemp -d)   # a new empty scratch folder ($( ) is lesson 026)
cd "$dir" || exit 1
touch a.txt b.txt notes.md

echo *.txt          # a.txt b.txt
echo "*.txt"        # *.txt: quoted, so not a pattern
echo ?.txt          # a.txt b.txt: ? matches one character
echo *.csv          # *.csv: no match, so the pattern stays

pattern="*.txt"
echo $pattern       # a.txt b.txt: the value was globbed
echo "$pattern"     # *.txt

sum="2 * 3"
echo $sum           # 2 a.txt b.txt notes.md 3 (!)
echo "$sum"         # 2 * 3

cd / && rm -rf "$dir"

# question="Ready?"; echo $question   # PITFALL: prints Ready1 if a file
#                                     #   called Ready1 exists here

# TRY IT: echo [ab].txt and echo [!a]*. What does each match?
