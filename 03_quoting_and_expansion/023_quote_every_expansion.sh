#!/usr/bin/env bash
# 023: Quote every expansion
#
# Lessons 021 and 022 lead to the rule most shell bugs break: put double
# quotes around every $var and $(command) that you use as an argument. Leave
# them out only when you really want splitting and globbing, which is rare.
# Here an unquoted name turns one file into four arguments.
#
# Run: ./run 23

dir=$(mktemp -d)
cd "$dir" || exit 1

file="my report *.txt"
touch "$file" other.txt          # two files

printf '[%s]\n' $file            # [my] [report] [my report *.txt] [other.txt]
printf '[%s]\n' "$file"          # [my report *.txt]

# rm $file                       # PITFALL: deletes other.txt as well, and
#                                #   complains that "my" and "report" are missing
rm "$file"
echo *                           # other.txt

# On the right of an assignment, splitting and globbing do not happen, so
# copy=$file is safe. Quoting it anyway does no harm.
copy=$file
printf '[%s]\n' "$copy"

cd / && rm -rf "$dir"

# TRY IT: run shellcheck on this file (see the README). It flags the
# unquoted $file.
