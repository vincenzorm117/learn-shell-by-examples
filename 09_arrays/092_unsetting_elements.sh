#!/usr/bin/env bash
# 092: Removing elements
#
# unset 'a[i]' removes one element. The others keep their indices, so the
# array now has a gap (lesson 090). To renumber it, copy it: a=("${a[@]}").
# unset a removes the whole array.
#
# Run: ./run 92

pets=(cat dog fish bird)
unset 'pets[1]'
echo "${pets[@]}"             # cat fish bird
echo "${!pets[@]}"            # 0 2 3: index 1 is gone, the others did not move

pets=("${pets[@]}")           # renumber
echo "${!pets[@]}"            # 0 1 2

# Removing by value: keep every element that is not "fish".
kept=()
for pet in "${pets[@]}"; do
    [[ $pet != fish ]] && kept+=("$pet")
done
echo "${kept[@]}"             # cat bird

unset pets
echo "${#pets[@]}"            # 0

# pets[1]=""   # PITFALL: the element still exists, only empty: ${#pets[@]} does not go down
# unset pets[1]   # PITFALL: unquoted, pets[1] is a glob: if a file named pets1 is here, bash runs unset pets1

# TRY IT: remove the last element with unset 'kept[-1]'.
