#!/usr/bin/env bash
# 076: Removing a prefix or a suffix
#
# ${var#pattern} removes the shortest match of a glob pattern from the start,
# ${var##pattern} the longest. % and %% do the same at the end. They are how
# shell scripts take file names apart without calling basename or dirname.
# (On a US keyboard # is left of $ and % is right of it: start and end.)
#
# Run: ./run 76

path="/home/ada/notes.backup.txt"
echo "${path##*/}"    # notes.backup.txt: drop everything up to the last /
echo "${path%/*}"     # /home/ada: drop the last / and what follows

file="notes.backup.txt"
echo "${file%.*}"     # notes.backup: shortest ".something" at the end
echo "${file%%.*}"    # notes: longest
echo "${file#*.}"     # backup.txt: shortest "something." at the start
echo "${file##*.}"    # txt: the extension

version="v1.2.3"
echo "${version#v}"   # 1.2.3

# If the pattern does not match, nothing is removed.
echo "${file%.zip}"   # notes.backup.txt

# name=README; echo "${name##*.}"   # PITFALL: prints README, not "": no dot, nothing removed

# TRY IT: what do ${path#/*/} and ${path##/*/} print? Guess, then check.
