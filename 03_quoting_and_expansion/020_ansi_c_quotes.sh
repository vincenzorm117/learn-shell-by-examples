#!/usr/bin/env bash
# 020: $'...' quotes
#
# $'...' is a third kind of quotes. It works like single quotes, but it reads
# backslash escapes, as printf does: \n, \t, \\, \' and \xHH. It is the way to
# put a tab, a newline or a single quote into a variable.
#
# Run: ./run 20

echo $'one\ttwo'            # one, a tab, two
echo $'first\nsecond'       # two lines
echo $'it\'s easy'          # it's easy
echo $'\x41\x42\x43'        # ABC: characters by their hex code

tab=$'\t'
newline=$'\n'
echo "a${tab}b"
echo "line 1${newline}line 2"

# $'...' and "..." are different: double quotes do not read \n.
echo "no\nchange"           # no\nchange

# echo '$\t'   # PITFALL: the $ is inside the quotes, so this prints $\t

# TRY IT: print a table header with $'name\tage\tcity'.
