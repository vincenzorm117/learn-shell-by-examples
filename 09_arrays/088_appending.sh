#!/usr/bin/env bash
# 088: Appending to an array
#
# name+=(x y) adds elements to the end of an array. It is how you build a list
# bit by bit, for example the options of a command you are about to run.
#
# Run: ./run 88

list=()
list+=(one)
list+=("two words" three)
echo "${#list[@]} elements"           # 3 elements
printf '[%s]\n' "${list[@]}"          # [one] [two words] [three], one per line

# Building a command's options, then running it.
opts=(-l)
show_all=yes
[[ $show_all == yes ]] && opts+=(-a)
echo "would run: ls ${opts[*]}"       # would run: ls -l -a

# list+="four"   # PITFALL: no new element: the text is added to the end of element 0, making "onefour"

# TRY IT: append every argument of the lesson: list+=("$@"), then run
# ./run 88 x "y z" and count the elements.
