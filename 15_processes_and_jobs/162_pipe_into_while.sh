#!/usr/bin/env bash
# 162: A pipe into while loses variables
#
# Each part of a pipeline runs in a subshell (lesson 161). So in
# `cmd | while read ...; do count=...; done`, the loop changes a copy, and the
# variable is back to its old value after the loop. Fixes: feed the loop with
# process substitution, `done < <(cmd)`, or turn on `shopt -s lastpipe`, which
# runs the last part of a pipeline in the current shell.
#
# Run: ./run 162

list() { printf '%s\n' apple banana cherry; }

count=0
list | while IFS= read -r fruit; do
    ((count++))
done
echo "pipe: $count"                   # pipe: 0  (the loop counted in a copy)

count=0
while IFS= read -r fruit; do
    ((count++))
done < <(list)
echo "process substitution: $count"   # process substitution: 3

# <(cmd) stands for a file name, such as /dev/fd/63, that reads cmd's output.
echo <(true)                          # /dev/fd/63, or similar

shopt -s lastpipe   # works in scripts; in your terminal it needs `set +m` too
count=0
list | while IFS= read -r fruit; do
    ((count++))
done
echo "lastpipe: $count"               # lastpipe: 3
shopt -u lastpipe

# Reading lines into an array is a common case, and mapfile does it in one go.
mapfile -t fruits < <(list)
echo "${#fruits[@]} fruits, the last is ${fruits[-1]}"   # 3 fruits, the last is cherry

# list | mapfile -t fruits   # PITFALL: the array is filled in a subshell and
#                            # is empty afterwards (unless lastpipe is on)

# TRY IT: echo hello | read word; echo "[$word]". Then fix it with lastpipe.
