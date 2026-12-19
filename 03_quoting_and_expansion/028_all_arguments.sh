#!/usr/bin/env bash
# 028: "$@", $* and "$*"
#
# $1, $2... are the positional parameters: a script's or a function's
# arguments. $# counts them. `set -- ...` replaces them, which lets this
# lesson try them out. "$@" gives every argument as its own word, exactly as
# passed. Almost always, that is the one you want.
#
# Run: ./run 28

set -- "one two" three
echo "count: $#, first: $1, second: $2"

printf '[%s]\n' "$@"   # [one two] [three]: each argument kept whole
printf '[%s]\n' $@     # [one] [two] [three]: unquoted, so split again
printf '[%s]\n' $*     # [one] [two] [three]: the same
printf '[%s]\n' "$*"   # [one two three]: one word, joined with spaces

# "$*" joins with the first character of IFS. The ( ) runs its contents in a
# copy of the shell, a subshell, so the change to IFS ends at the ).
(IFS=,; echo "$*")     # one two,three

set --                 # no arguments at all
echo "count: $#"       # 0
printf '[%s]\n' "$@"   # []: printf ran once with no argument; "$@" gave no word

# for f in $*; do ...   # PITFALL: a file named "my notes.txt" arrives as two
#                       #   names; use "$@"

# TRY IT: ./run 28 ignores its own arguments because of the set --. Delete
# the first set -- line and run ./run 28 "a b" c.
