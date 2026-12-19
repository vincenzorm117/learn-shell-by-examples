#!/usr/bin/env bash
# 151: File names with spaces and newlines
#
# A file name may hold any character but / and the NUL byte: spaces, a
# newline, a leading dash. A glob hands each name over as one word, so
# `for f in *` is safe. For find, end each name with NUL (-print0) and read
# up to NUL with `read -d ''`.
#
# Run: ./run 151

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1
touch plain.txt "two words.txt" $'new\nline.txt' ./-dash.txt

# %q prints a name the way you would type it, so a newline shows as \n.
for f in *; do
    printf '%q\n' "$f"
done
# -dash.txt
# $'new\nline.txt'
# plain.txt
# two\ words.txt

# find with -print0, sorted with sort -z, read one name at a time.
count=0
while IFS= read -r -d '' f; do
    ((count++))
    printf 'found %q\n' "${f#./}"
done < <(find . -type f -print0 | sort -z)
echo "$count files"   # 4 files

# NUL-separated names can go straight to xargs -0 as well. Delete every
# name with a space in it, then list what is left.
find . -name '* *' -print0 | xargs -0 rm --
printf '%q\n' *   # -dash.txt, $'new\nline.txt', plain.txt

# for f in $(ls); do ...   # PITFALL: splits "two words.txt" into two names,
#                          # and the newline name into two as well
# rm *                     # PITFALL: -dash.txt is read as an option to rm;
#                          # write rm -- * or rm ./* instead

# TRY IT: change the while loop to read lines (drop -d '' and -print0), and
# count again.
