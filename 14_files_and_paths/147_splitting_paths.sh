#!/usr/bin/env bash
# 147: Splitting paths
#
# Parameter expansion takes a path apart without starting a program:
# ${p##*/} is the file name and ${p%/*} the folder. basename and dirname do
# the same job and get the odd cases right (no slash, a trailing slash), but
# each call starts a new process, which is slow inside a big loop.
#
# Run: ./run 147

path=/home/ada/notes/report.final.txt

file=${path##*/}     # remove the longest match of */ from the front
folder=${path%/*}    # remove the shortest match of /* from the end
echo "file:   $file"           # report.final.txt
echo "folder: $folder"         # /home/ada/notes
echo "stem:   ${file%.*}"      # report.final   (% removes the shortest match)
echo "first:  ${file%%.*}"     # report         (%% removes the longest)
echo "ext:    ${file##*.}"     # txt

echo "basename: $(basename "$path")"       # report.final.txt
echo "dirname:  $(dirname "$path")"        # /home/ada/notes
echo "no .txt:  $(basename "$path" .txt)"  # report.final

# Where the two ways differ.
p=notes.txt
echo "${p%/*} vs $(dirname "$p")"          # notes.txt vs .
p=/tmp/stuff/
echo "[${p##*/}] vs [$(basename "$p")]"    # [] vs [stuff]

# Only take an extension when the name has a dot.
name=Makefile
if [[ $name == *.* ]]; then echo "ext: ${name##*.}"; else echo "$name has no extension"; fi

# ext=${name##*.}   # PITFALL: with no dot nothing is removed, so ext is "Makefile"

# TRY IT: set path=/report.txt and see what ${path%/*} gives. (An empty
# string: the folder is /, which this trick cannot print.)
