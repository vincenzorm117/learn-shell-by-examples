#!/usr/bin/env bash
# 025: Tilde expansion
#
# A ~ at the start of a word means your home folder, the same as $HOME. It
# works only unquoted, and only at the start of a word or right after the = or
# : of an assignment. In scripts, "$HOME" is clearer and works inside quotes.
#
# Run: ./run 25

echo ~               # your home folder
echo ~/notes.txt     # a path inside it
echo "$HOME/notes.txt"
echo "~/notes.txt"   # ~/notes.txt: quoted, so no expansion
echo a~b             # a~b: not at the start of the word

backup=~/backup      # expanded in an assignment, too
echo "$backup"

echo ~root           # another user's home: /var/root on macOS, /root on Linux

# cd "~/Documents"   # PITFALL: "No such file or directory": looks for a
#                    #   folder literally called ~

# TRY IT: echo ~+ and ~-. They are the current and the previous folder.
