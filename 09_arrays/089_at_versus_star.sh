#!/usr/bin/env bash
# 089: "${a[@]}", "${a[*]}" and unquoted
#
# "${a[@]}" gives every element as its own word, exactly as stored. This is
# almost always what you want. "${a[*]}" joins all elements into ONE word,
# separated by the first character of IFS (a space by default). Unquoted,
# both split on spaces and expand globs, which breaks elements apart.
#
# Run: ./run 89

files=("my notes.txt" "todo.txt")

echo 'quoted @:'
printf '  [%s]\n' "${files[@]}"     # [my notes.txt] [todo.txt]: 2 words

echo 'quoted *:'
printf '  [%s]\n' "${files[*]}"     # [my notes.txt todo.txt]: 1 word

echo 'unquoted:'
printf '  [%s]\n' ${files[@]}       # [my] [notes.txt] [todo.txt]: 3 words

# * joins with the first character of IFS: a handy way to join a list.
IFS=,
echo "${files[*]}"                  # my notes.txt,todo.txt
unset IFS                           # back to the default behaviour

# The same rules hold for "$@" and "$*", the arguments of a script or function.

# rm ${files[@]}   # PITFALL: tries to delete "my" and "notes.txt", not "my notes.txt"

# TRY IT: set IFS=" - " before joining. Which character is used?
