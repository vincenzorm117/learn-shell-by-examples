#!/usr/bin/env bash
# 031: Integer division and modulo
#
# / divides whole numbers and drops what is after the point, always rounding
# towards zero. % gives the remainder, which takes the sign of the left-hand
# number. Both matter when you count pages, split up seconds, or test for
# even numbers.
#
# Run: ./run 31

echo $(( 7 / 2 ))     # 3: not 3.5
echo $(( 7 % 2 ))     # 1
echo $(( -7 / 2 ))    # -3: towards zero, not down to -4
echo $(( -7 % 2 ))    # -1: the sign of the left side
echo $(( 7 % -2 ))    # 1

# Order matters, since every division throws its remainder away.
echo $(( 10 / 3 * 3 ))      # 9
echo $(( 10 * 3 / 3 ))      # 10

# Some everyday uses.
secs=125
echo "$(( secs / 60 )) min $(( secs % 60 )) s"   # 2 min 5 s
items=21 per_page=10
echo "pages: $(( (items + per_page - 1) / per_page ))"   # 3: division rounded up
echo "percent: $(( 100 * 1 / 3 ))%"              # 33%: multiply first

# A remainder that is never negative, for wrapping around (days, clock hours):
n=-7
echo $(( (n % 3 + 3) % 3 ))   # 2

# echo $(( 100 * (1 / 3) ))   # PITFALL: prints 0: 1 / 3 is already 0

# TRY IT: what is $(( -1 / 2 ))? And $(( -1 % 2 ))?
