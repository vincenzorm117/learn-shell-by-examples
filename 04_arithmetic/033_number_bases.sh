#!/usr/bin/env bash
# 033: Number bases
#
# In $(( )), BASE#digits reads a number in any base from 2 to 64, and 0x...
# is hexadecimal. The result is always printed in base 10. To print a number
# in hex or octal, use printf (lesson 005).
#
# Run: ./run 33

echo $(( 16#ff ))       # 255
echo $(( 0xff ))        # 255
echo $(( 2#101 ))       # 5
echo $(( 8#17 ))        # 15
echo $(( 36#z ))        # 35: digits go on with letters

hex=1f
echo $(( 16#$hex ))     # 31: the digits can come from a variable

printf '%x %o\n' 255 8   # ff 10: back again with printf
printf '%#x\n' 255       # 0xff: # adds the 0x

# A permission mode such as 755 is octal: 7 = 4+2+1 = read, write, run.
echo $(( 8#755 ))       # 493

# echo $(( 2#102 ))   # PITFALL: "value too great for base": 2 is not a binary digit

# TRY IT: work out 16#ff + 2#1 and print the result in hex.
