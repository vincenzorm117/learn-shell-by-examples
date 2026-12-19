#!/usr/bin/env bash
# 004: printf
#
# printf takes a format, then arguments to put in it. %s is replaced by the
# next argument. Unlike echo, printf adds no newline: write \n yourself.
#
# Run: ./run 4

printf "Hello, %s\n" "world"
printf "%s plus %s is %s\n" 2 3 5

# If there are more arguments than placeholders, the format is used again.
printf "item: %s\n" apple pear plum

# To print text as is, give it as an argument, not as the format.
printf "%s\n" "100% sure \n stays as typed"

# printf "100% sure\n"   # PITFALL: "% s" is read as a placeholder; output is garbled
