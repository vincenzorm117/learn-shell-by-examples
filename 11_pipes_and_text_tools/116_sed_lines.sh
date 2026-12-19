#!/usr/bin/env bash
# 116: sed: choosing lines, and editing a file
#
# A sed command can start with an address that picks the lines it applies to:
# a line number, $ for the last line, a /regex/, or a range like 2,4. `d`
# deletes lines. `p` prints them, and with -n sed prints nothing else, which
# turns sed into a line picker. To change a file, see the end of the lesson.
#
# Run: ./run 116

lines() { printf '%s\n' one two three four five; }

lines | sed -n '2p'            # two
lines | sed -n '2,4p'          # two three four
lines | sed -n '$p'            # five
lines | sed '1d'               # everything but the first line
lines | sed '/o/d'             # three five: lines without an "o"
lines | sed -n '/two/,/four/p' # from a line matching two to one matching four
lines | sed '3s/three/THREE/'  # the s command with an address

# Without -n, p prints the line twice: once for p, once as usual.
printf 'x\n' | sed 'p'         # x x

# Editing a file in place. `sed -i` differs: GNU takes `-i`, macOS needs
# `-i ''`. A suffix written right after -i works on both, and keeps a backup.
dir=$(mktemp -d)
printf 'color=red\nsize=big\n' >"$dir/settings"
sed -i.bak 's/red/blue/' "$dir/settings" && rm "$dir/settings.bak"
cat "$dir/settings"            # color=blue size=big

# The other portable way: write a new file, then move it over the old one.
sed 's/big/small/' "$dir/settings" >"$dir/settings.new" &&
    mv "$dir/settings.new" "$dir/settings"
cat "$dir/settings"            # color=blue size=small
rm -rf "$dir"

# sed 's/a/b/' file > file   # PITFALL: the shell empties file before sed reads it: the file is lost
# sed -i 's/a/b/' file       # PITFALL: on macOS this takes 's/a/b/' as the backup suffix, then fails

# TRY IT: print lines 2 to the end with sed -n '2,$p', then do the same with
# tail -n +2 (lesson 121).
