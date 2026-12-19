#!/usr/bin/env bash
# 087: Arrays
#
# An array holds a list of strings, numbered from 0. Create one with
# name=(a b c), read one element with ${name[i]}, and get the number of
# elements with ${#name[@]}. Arrays are the safe way to keep a list of file
# names or arguments, because each element can hold spaces.
#
# Run: ./run 87

fruits=(apple banana "star fruit")
echo "${fruits[0]}"          # apple
echo "${fruits[2]}"          # star fruit
echo "${#fruits[@]}"         # 3: the number of elements
echo "${fruits[-1]}"         # star fruit: negative indices count from the end

fruits[1]="blueberry"        # replace one element
echo "${fruits[1]}"          # blueberry

# Every element, one per line. "${fruits[@]}" is explained in lesson 089.
for fruit in "${fruits[@]}"; do
    echo "- $fruit"
done

echo "${#fruits[2]}"         # 10: with an index, # is that element's length

# echo $fruits[1]   # PITFALL: prints apple[1]: $fruits is element 0, then the text [1]

# TRY IT: create an empty array with empty=() and print its length.
