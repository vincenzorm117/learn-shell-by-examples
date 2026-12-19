#!/usr/bin/env bash
# 073: Substrings
#
# ${var:offset:length} cuts a piece out of a string. Offsets start at 0. Leave
# out the length to go to the end. A negative offset counts from the end, and
# a negative length stops that many characters before the end.
#
# Run: ./run 73

s="Hello, world"
echo "${s:7}"         # world: from offset 7 to the end
echo "${s:0:5}"       # Hello: 5 characters from offset 0
echo "${s: -5}"       # world: the last 5 (note the space before the minus)
echo "${s: -5:3}"     # wor
echo "${s:7:-2}"      # wor: from offset 7, stopping 2 before the end
echo "[${s:50}]"      # []: past the end you get an empty string, not an error

# The offset and length are arithmetic, so variables need no $.
start=1
echo "${s:start:start+3}"   # ello

# echo "${s:-5}"   # PITFALL: prints Hello, world: ":-" is the default-value form (lesson 074)

# TRY IT: print the first character of s, then everything but the first
# character.
