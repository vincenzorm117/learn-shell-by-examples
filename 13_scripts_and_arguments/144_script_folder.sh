#!/usr/bin/env bash
# 144: Finding the script's own folder
#
# Relative paths in a script are relative to the folder the USER is in, not
# to the script. To use files that sit next to the script (a config, a
# library, test data), find its folder: ${BASH_SOURCE[0]} is the path of the
# current file, even inside a sourced file, where $0 would name the caller.
# cd into its dirname and pwd turns it into a full path.
#
# Run: ./run 144

echo "you are in:    $PWD"
echo "\$0:            $0"
echo "BASH_SOURCE:   ${BASH_SOURCE[0]}"

# The usual one-liner. It works for relative paths, and paths with spaces.
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
echo "script folder: $here"

# Now neighbouring files can be found from anywhere.
echo "lessons next to me: $(ls "$here" | grep -c '^[0-9]')"
echo "first lesson here: $(ls "$here" | head -n 1)"

# The cd happened in the $( ) subshell, so this shell did not move.
echo "still in:      $PWD"

# A symlink to the script gives the link's folder. Following links needs
# readlink -f (GNU, and macOS 12.3 and newer) or realpath, or a loop with
# readlink: one more reason to keep scripts simple.

# cat config.txt   # PITFALL: reads config.txt from wherever the user is; use "$here/config.txt"

# TRY IT: run the lesson from another folder, such as `cd /tmp` and then the
# full path to ./run, and compare the lines.
