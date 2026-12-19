#!/usr/bin/env bash
# 081: Splitting a string with IFS and read
#
# IFS, the "internal field separator", holds the characters that split words.
# Setting it in front of read changes it for that one command. read gives each
# field to the next variable, and the last variable gets the rest. read -a
# puts the fields into an array instead (arrays are section 9).
#
# Run: ./run 81

line="ada,36,London"
IFS=, read -r name age city <<<"$line"   # <<< feeds a string to stdin (lesson 103)
echo "$name is $age and lives in $city"

IFS=, read -r first rest <<<"$line"
echo "$first / $rest"           # ada / 36,London: the last one gets the rest

IFS=, read -ra parts <<<"a,b,,d"
echo "${#parts[@]} fields"      # 4 fields: the empty one between ,, is kept
echo "third: [${parts[2]}]"     # third: []

# With the default IFS (space, tab, newline), runs of spaces count as one,
# and spaces at the ends are dropped.
read -ra words <<<"   lots   of    space  "
echo "${#words[@]} words"       # 3 words

# IFS=, read -ra parts <<<"a,b,"   # PITFALL: 2 fields, not 3: a trailing empty field is dropped

# TRY IT: split a PATH-like string "/bin:/usr/bin:/opt/bin" on colons.
