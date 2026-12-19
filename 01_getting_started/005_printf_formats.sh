#!/usr/bin/env bash
# 005: printf formats
#
# Placeholders can set a width, an alignment and a precision, which makes
# printf the tool for tables and numbers. %d is a whole number, %f a decimal
# number, %x hexadecimal, and %% a literal percent sign.
#
# Run: ./run 5

printf "[%8s]\n" "right"     # padded to 8, aligned right
printf "[%-8s]\n" "left"     # a minus aligns left
printf "[%05d]\n" 42         # zero-padded
printf "[%.2f]\n" 3.14159    # two decimal places
printf "[%x] [%o]\n" 255 8   # hexadecimal and octal
printf "[%d%%]\n" 50         # %% prints one %

# A small table.
printf "%-6s %5s\n" name score
printf "%-6s %5d\n" ada 97 bob 8

# printf "%d\n" ten   # PITFALL: "invalid number": %d needs a whole number
