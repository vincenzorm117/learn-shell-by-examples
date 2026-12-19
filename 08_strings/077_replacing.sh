#!/usr/bin/env bash
# 077: Search and replace
#
# ${var/pattern/text} replaces the first match of a glob pattern, and
# ${var//pattern/text} replaces every match. /# and /% only match at the
# start or at the end. Leave out the text to delete the matches.
#
# Run: ./run 77

s="one two two three"
echo "${s/two/2}"       # one 2 two three: the first match only
echo "${s//two/2}"      # one 2 2 three: every match
echo "${s// /_}"        # one_two_two_three
echo "${s/#one/1}"      # 1 two two three: only at the start
echo "${s/%three/3}"    # one two two 3: only at the end
echo "${s//two}"        # one   three: no text, so the matches are deleted

# The pattern is a glob, so [ ] classes work.
file="report 2024.txt"
echo "${file//[0-9]/#}"         # report ####.txt
echo "${file//[!a-z]/}"         # reporttxt: keep only lower-case letters

# To search for text held in a variable, quote it so * or ? in it are literal.
find="*"
text="a*b*c"
echo "${text//"$find"/-}"       # a-b-c

# echo "${s/two/&&}"   # PITFALL: bash 5.2+ prints one twotwo two three: & is the matched text

# TRY IT: turn "2024-03-15" into "2024/03/15" with one expansion.
