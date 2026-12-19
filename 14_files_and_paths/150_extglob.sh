#!/usr/bin/env bash
# 150: Extended globs
#
# `shopt -s extglob` adds patterns with alternatives: ?(a|b) zero or one,
# *(a|b) any number, +(a|b) one or more, @(a|b) exactly one, and !(a|b)
# anything except. They work in file globs, in case, and in ${var//pattern}.
# Inside [[ == ]] they work even without the option.
#
# Run: ./run 150

shopt -s extglob   # turn it on early: bash reads a line before running it

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1
touch app.log app.txt data.csv notes.txt old.tmp

for f in *; do
    [[ $f == !(*.tmp) ]] && echo "not tmp: $f"   # all but old.tmp
done
for f in *; do
    [[ $f == *.@(txt|csv) ]] && echo "txt or csv: $f"   # app.txt data.csv notes.txt
done

for v in 42 -7 4.2 ""; do
    if [[ $v == ?(-)+([0-9]) ]]; then
        echo "[$v] is a whole number"
    else
        echo "[$v] is not"
    fi
done

s="   lots of space   "
s=${s##+( )}   # remove the longest run of leading spaces
s=${s%%+( )}   # and of trailing ones
echo "[$s]"    # [lots of space]

# With the option on, a glob can use them directly too:
#   echo !(*.tmp)       app.log app.txt data.csv notes.txt
#   rm -- !(*.c|*.h)    delete everything except C sources
# This file avoids that form because `bash -n` (lesson 166) only reads the
# file and never runs the shopt line, so it reports a syntax error there.

# shopt -s extglob inside the same function or if-block that uses !(...)   # PITFALL:
# bash parses the whole block first and stops with "syntax error near
# unexpected token `('"

# TRY IT: add the line `echo !(*.tmp)` near the end and run the lesson.
