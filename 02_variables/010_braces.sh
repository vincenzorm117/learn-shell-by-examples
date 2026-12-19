#!/usr/bin/env bash
# 010: $var and ${var}
#
# A variable name is letters, digits and underscores, and cannot start with a
# digit. After $, bash takes the longest name it can. When the next character
# could be part of a name, put the name in braces: ${var}. The braces never
# hurt, so use them whenever you are unsure.
#
# Run: ./run 10

fruit=apple

echo "I like ${fruit}s"    # I like apples
echo "I like $fruits"      # I like      : a variable called fruits, which is empty
echo "${fruit}_pie"        # apple_pie
echo "[$fruit_pie]"        # []          : fruit_pie is one name, and it is not set
echo "$fruit-pie"          # apple-pie   : a - cannot be part of a name, so no braces needed
echo "$fruit.txt"          # apple.txt   : neither can a dot

# echo "Total: $fruit_count items"   # PITFALL: prints "Total:  items": you meant ${fruit}_count

# TRY IT: set version=2 and print report_v2.txt using it.
