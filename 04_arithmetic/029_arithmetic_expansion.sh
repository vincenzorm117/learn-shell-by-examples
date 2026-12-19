#!/usr/bin/env bash
# 029: Arithmetic with $(( ))
#
# $(( expression )) works out whole-number arithmetic and is replaced by the
# result. Inside it, the usual operators and precedence apply, spaces do not
# matter, and variables need no $. Numbers are 64-bit integers: there are no
# decimals.
#
# Run: ./run 29

echo $(( 2 + 3 ))           # 5
echo $(( 2 + 3 * 4 ))       # 14
echo $(( (2 + 3) * 4 ))     # 20
echo $(( 2 ** 10 ))         # 1024: ** is a power

width=7 height=3
area=$(( width * height ))  # no $ needed on names inside
echo "area: $area"          # area: 21
echo "$width x $height = $(( width * height ))"

echo $(( 5 > 3 )) $(( 5 < 3 ))    # 1 0: a comparison gives 1 or 0
echo $(( 2 ** 63 ))         # -9223372036854775808: past the largest number, it wraps

echo 2 + 3                  # 2 + 3: without $(( )) it is only text

# echo $(( 10 / 0 ))   # PITFALL: "division by 0 (error token is "0")", and the
#                      #   script stops right there

# TRY IT: how many seconds are there in a week? Let bash work it out.
