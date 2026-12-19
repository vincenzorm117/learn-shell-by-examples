#!/usr/bin/env zsh
# 180: Glob qualifiers
#
# A zsh glob can end with qualifiers in parentheses that filter and sort the
# matches: (.) plain files, (/) folders, (om) newest first, [1,2] the first
# two. This replaces many uses of find and ls. Also, a glob that matches
# nothing is an error in zsh, and stops the script; the (N) qualifier makes it
# expand to nothing instead (bash prints the pattern itself).
#
# Run: ./run 180

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd $dir

mkdir docs src
print hello > notes.txt
print hi > todo.txt
print '#!/bin/sh' > build.sh
chmod +x build.sh
touch -t 202401010000 notes.txt   # set modification times: oldest...
touch -t 202402010000 build.sh
touch -t 202403010000 todo.txt    # ...newest
touch -t 202401010000 docs/guide.txt

print -l *                 # build.sh docs notes.txt src todo.txt, sorted by name
print "files:   " *(.)     # build.sh notes.txt todo.txt
print "folders: " *(/)     # docs src
print "run me:  " *(*)     # build.sh: (*) means executable files
print "newest:  " *(.om[1,2])   # todo.txt build.sh: o = order by, m = modified
print "oldest:  " *(.Om[1])     # notes.txt: capital O reverses the order
print "all txt: " **/*.txt      # docs/guide.txt notes.txt todo.txt: ** goes
                                # into folders (bash needs shopt -s globstar)

# (N): no matches gives an empty list, not an error.
md_files=( *.md(N) )
print "$#md_files markdown files"   # 0 markdown files

# print *.md   # PITFALL: "zsh: no matches found: *.md", and the script stops
#              # right there. In bash it would print *.md.

# TRY IT: try *(.L-10): files smaller than 10 bytes (L is the size).
