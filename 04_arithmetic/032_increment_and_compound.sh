#!/usr/bin/env bash
# 032: ++, += and friends
#
# Inside (( )) a variable can be changed in place, as in C: ++ and -- add or
# take one, and +=, -=, *=, /= and %= combine an operator with assignment.
# n=$(( n + 1 )) does the same and is the portable, POSIX form.
#
# Run: ./run 32

n=5
(( n++ ))
echo "$n"            # 6
(( n += 10 ))
echo "$n"            # 16
(( n *= 2 ))
echo "$n"            # 32
(( n-- ))
echo "$n"            # 31
n=$(( n + 1 ))
echo "$n"            # 32

# n++ gives the old value, then adds one; ++n adds one first.
i=1
echo $(( i++ ))      # 1
echo "$i"            # 2
echo $(( ++i ))      # 3

# Outside (( )), += on a plain variable appends text (lesson 016).
count=0
count+=1
echo "$count"        # 01: text, not a sum

# TRY IT: set a=1 b=2, then run (( a += b, b *= 10 )). The comma runs both.
