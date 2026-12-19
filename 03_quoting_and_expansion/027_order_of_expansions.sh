#!/usr/bin/env bash
# 027: The order of expansions
#
# Bash expands a command line in a fixed order:
#   1. braces        {a,b}  {1..3}
#   2. tilde         ~
#   3. $var, $(( )) and $( ), from left to right
#   4. word splitting of unquoted results
#   5. globbing of unquoted results
#   6. quote removal
# A step never sees work that only a later step produces, and the result of
# step 3 is not read again for $, ~ or braces. That explains every line below.
#
# Run: ./run 27

n=3
echo {1..$n}         # {1..3}: braces came first, while $n was still text

tilde="~"
echo $tilde          # ~: tilde expansion was already over

braces="{a,b}"
echo $braces         # {a,b}

dollar='$HOME'
echo $dollar         # $HOME: a value is never expanded a second time

dir=$(mktemp -d)
cd "$dir" || exit 1
touch a.txt b.txt
star="*.txt"
echo $star           # a.txt b.txt: globbing (step 5) does use the result
cd / && rm -rf "$dir"

# To expand a value again you would need `eval`, which runs any code hidden in
# the value. Brace ranges with variables are better done with a loop (lesson
# 051) or seq.

# TRY IT: echo {1..3}$n and echo $n{a,b}. Work out each answer before you run it.
