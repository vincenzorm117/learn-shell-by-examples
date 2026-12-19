#!/usr/bin/env bash
# 097: Sorting an array
#
# Bash cannot sort, but sort can. Print the elements one per line, sort them,
# and read the lines back with mapfile. Quoting "${a[@]}" keeps elements with
# spaces whole. For elements that might contain newlines, use NUL bytes as the
# separator instead: printf '%s\0', sort -z and mapfile -d ''.
#
# Run: ./run 97

names=("bob" "Ada Lovelace" "carol" "Alan Turing")
mapfile -t sorted < <(printf '%s\n' "${names[@]}" | LC_ALL=C sort)
printf '%s\n' "${sorted[@]}"       # Ada Lovelace, Alan Turing, bob, carol

nums=(10 9 100 1)
mapfile -t nums < <(printf '%s\n' "${nums[@]}" | sort -n)
echo "${nums[*]}"                   # 1 9 10 100

# The fully safe version, for any text at all.
odd=($'line\nbreak' "apple")
mapfile -d '' -t safe < <(printf '%s\0' "${odd[@]}" | LC_ALL=C sort -z)
echo "${#safe[@]} elements, first: ${safe[0]}"   # 2 elements, first: apple

# sorted=($(printf '%s\n' "${names[@]}" | sort))   # PITFALL: 6 elements, not 4: the result is split on spaces

# TRY IT: sort the names in reverse with sort -r.
