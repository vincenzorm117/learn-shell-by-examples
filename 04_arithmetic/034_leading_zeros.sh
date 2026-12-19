#!/usr/bin/env bash
# 034: The leading zero trap
#
# In $(( )), a number that starts with 0 is read as octal (base 8). So 010 is
# 8, and 08 or 09 are errors, since octal has no digits 8 and 9. This bites
# with dates and times, which are often zero-padded. 10#$var forces base 10.
#
# Run: ./run 34

echo $(( 010 ))           # 8, not 10
echo $(( 007 ))           # 7: fine, by luck

month=08
echo $(( 10#$month + 1 ))   # 9

hour=$(date +%H)            # two digits, such as 09
echo "next hour: $(( (10#$hour + 1) % 24 ))"

# echo $(( month + 1 ))   # PITFALL: "08: value too great for base (error token
#                         #   is "08")", and the script stops. Only in August
#                         #   and September, so it passes tests all year.

# 10#$var needs at least one digit: an empty $var is an error there, and so is
# a minus sign, as in 10#-5. Check the text first (lesson 036).

# TRY IT: printf '%02d\n' 8 turns a number back into the zero-padded form.
