#!/usr/bin/env bash
# 090: Indices and sparse arrays
#
# Bash arrays may have gaps: you can set element 10 without elements 1 to 9.
# ${!a[@]} lists the indices that exist. ${#a[@]} counts elements, so it is not
# always the highest index plus one. To walk any array safely, loop over its
# indices.
#
# Run: ./run 90

colors=(red green blue)
echo "${!colors[@]}"          # 0 1 2

sparse=([2]=two [5]=five)
sparse[10]=ten
echo "${!sparse[@]}"          # 2 5 10
echo "${#sparse[@]}"          # 3
echo "[${sparse[3]}]"         # []: a missing element is just empty

for i in "${!sparse[@]}"; do
    echo "$i -> ${sparse[i]}"
done

# for ((i = 0; i < ${#sparse[@]}; i++)); do echo "${sparse[i]}"; done   # PITFALL: visits 0, 1, 2: prints two empty lines and "two"

# TRY IT: set colors[7]=violet and print the indices again.
