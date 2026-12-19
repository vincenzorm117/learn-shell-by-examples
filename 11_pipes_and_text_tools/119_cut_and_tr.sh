#!/usr/bin/env bash
# 119: cut and tr
#
# cut takes columns out of each line: -d sets the delimiter (one character)
# and -f picks fields, or -c picks character positions. tr works on single
# characters: it translates one set into another, deletes them with -d, or
# squeezes repeats with -s. tr only reads stdin; it takes no file names.
#
# Run: ./run 119

csv='ada,36,london
grace,45,new york'

cut -d, -f1 <<<"$csv"          # ada, grace
cut -d, -f1,3 <<<"$csv"        # ada,london: the delimiter stays
cut -d, -f2- <<<"$csv"         # from field 2 to the end
cut -c1-3 <<<"$csv"            # ada, gra

# cut's delimiter is exactly one character, and every one counts. With
# several spaces between columns, use awk (lesson 117) instead.
echo "a   b" | cut -d' ' -f2           # empty: field 2 is between two spaces
echo "a   b" | awk '{ print $2 }'      # b

echo "--- tr"
echo "hello" | tr 'a-z' 'A-Z'             # HELLO
echo "hello" | tr '[:lower:]' '[:upper:]' # the same, with character classes
echo "a,b,c" | tr ',' '\n'                # one per line
echo "h-e-l-l-o" | tr -d '-'              # hello
echo "too    many   spaces" | tr -s ' '   # too many spaces
echo "phone: 555-0101" | tr -cd '0-9'; echo   # -c: the complement; keeps digits: 5550101

# tr 'abc' 'x' maps a, b and c each to x. It does not replace the word "abc".
echo "abc cab" | tr 'abc' 'x'             # xxx xxx

# tr 'a-z' 'A-Z' file.txt   # PITFALL: a usage error ("extra operand" on Linux): tr reads only stdin, so use tr ... < file.txt

# TRY IT: turn "Hello, World" into "hello_world" with two tr commands.
