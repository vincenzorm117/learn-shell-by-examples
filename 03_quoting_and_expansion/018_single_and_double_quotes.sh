#!/usr/bin/env bash
# 018: Single and double quotes
#
# Quotes decide what the shell does with special characters. Inside single
# quotes nothing is special: the text is taken exactly as typed. Inside double
# quotes, $ still works (variables, and commands from lesson 026), but spaces,
# * and the rest are kept as they are.
#
# Run: ./run 18

name=Ada
echo 'single: $name and $(date) are kept as typed'
echo "double: $name is replaced by its value"
echo "double quotes keep   every   space, and a * too"

# Within double quotes, a backslash protects $, ", \ and `.
echo "a dollar: \$name, a quote: \", a backslash: \\"

# A single quote cannot appear inside single quotes, even after a backslash.
# Use double quotes, or close the quotes, add \', and open them again.
echo "it's easy"
echo 'it'\''s fiddly'

# Quoted and unquoted pieces that touch make a single word.
echo 'Hello, '"$name"'!'    # Hello, Ada!

# echo 'it\'s'   # PITFALL: the quote is not escaped; bash waits for another ' and
#                #   reports "unexpected EOF while looking for matching `''"

# TRY IT: print the line   She said "it's $5"   exactly, in two different ways.
