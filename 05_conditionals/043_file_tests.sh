#!/usr/bin/env bash
# 043: Testing files
#
# Scripts often need to know whether a file is there before they touch it.
# -e: exists, -f: is a regular file, -d: is a folder, -r: is readable,
# -s: exists and is not empty, a -nt b: a is newer than b.
#
# Run: ./run 43

dir=$(mktemp -d)        # a scratch folder, removed at the end
cd "$dir" || exit 1

echo "some text" > notes.txt   # > writes to a file (lesson 098)
: > empty.txt                  # an empty file (lesson 048)
mkdir photos

[[ -e notes.txt ]] && echo "notes.txt exists"
[[ -f notes.txt ]] && echo "notes.txt is a file"
[[ -d photos ]] && echo "photos is a folder"
[[ -f photos ]] || echo "photos is not a regular file"
[[ -e missing.txt ]] || echo "missing.txt does not exist"
[[ -r notes.txt ]] && echo "notes.txt is readable"
[[ -s notes.txt ]] && echo "notes.txt is not empty"
[[ -s empty.txt ]] || echo "empty.txt is empty"

sleep 1
touch newer.txt                # touch makes a file, or updates its time
[[ newer.txt -nt notes.txt ]] && echo "newer.txt is newer than notes.txt"

cd / && rm -rf "$dir"

# [[ -f $file ]] && echo found   # PITFALL: with file unset this is [[ -f "" ]]: quietly false, no error

# TRY IT: add `[[ -x notes.txt ]]` (executable?), then chmod +x notes.txt.
