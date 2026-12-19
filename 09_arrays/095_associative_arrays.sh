#!/usr/bin/env bash
# 095: Associative arrays
#
# declare -A makes an array indexed by strings: a map, dictionary or hash in
# other languages. You must declare it first. ${map[key]} reads a value, and
# [[ -v map[key] ]] tells whether a key exists, even if its value is empty.
#
# Run: ./run 95

declare -A capital=([France]=Paris [Japan]=Tokyo)
capital[Peru]=Lima
capital["New Zealand"]=Wellington    # quote keys that contain spaces

echo "${capital[Japan]}"             # Tokyo
echo "${capital[New Zealand]}"       # Wellington
echo "${#capital[@]} countries"      # 4 countries

country=Spain
if [[ -v capital[$country] ]]; then
    echo "known"
else
    echo "no capital for $country"   # this one is printed
fi

# Counting things: a missing key counts as 0 in arithmetic.
declare -A seen=()
for word in a b a c a; do
    ((seen[$word]++))
done
echo "a was seen ${seen[a]} times"   # a was seen 3 times

unset 'capital[Peru]'
echo "${#capital[@]} countries"      # 3 countries

# ages=([ada]=36)   # PITFALL: without declare -A this is an indexed array; "ada" counts as 0, so ${ages[bob]} is 36

# TRY IT: in a function, use local -A to make a map that only it can see.
