#!/usr/bin/env bash
# 096: Going through a map
#
# "${!map[@]}" gives the keys, and "${map[@]}" the values. Their order is NOT
# the order you added them in, and it can change between bash versions. When
# order matters, sort the keys first.
#
# Run: ./run 96

declare -A stock=([pears]=4 [apples]=10 [plums]=0 ["blood oranges"]=7)

echo "in whatever order bash keeps them:"
for fruit in "${!stock[@]}"; do
    echo "  $fruit: ${stock[$fruit]}"
done

echo "sorted by name:"
mapfile -t names < <(printf '%s\n' "${!stock[@]}" | sort)   # lesson 097 explains this
for fruit in "${names[@]}"; do
    echo "  $fruit: ${stock[$fruit]}"
done

total=0
for n in "${stock[@]}"; do
    ((total += n))
done
echo "total: $total"     # total: 21

# for fruit in ${!stock[@]}; do ...   # PITFALL: unquoted, "blood oranges" becomes two keys, both missing

# TRY IT: print only the fruits with a stock of 0.
