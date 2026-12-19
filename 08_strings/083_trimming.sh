#!/usr/bin/env bash
# 083: Trimming whitespace
#
# Bash has no trim, but # and % (lesson 076) can do it. ${s%%[![:space:]]*}
# deletes everything from the first non-space character on, which leaves
# exactly the leading whitespace. Removing THAT from the start trims the left
# side. The right side works the same way, mirrored.
#
# Run: ./run 83

s=$'  \t hello world  \n'

leading=${s%%[![:space:]]*}       # the whitespace at the start
s=${s#"$leading"}                 # quoted, so it is removed as plain text
trailing=${s##*[![:space:]]}      # the whitespace at the end
s=${s%"$trailing"}
echo "[$s]"                       # [hello world]: inner spaces are kept

# For a single line, read does the trimming for you: with the default IFS it
# drops spaces and tabs at both ends.
read -r t <<<"   padded   "
echo "[$t]"                       # [padded]

# TRY IT: put this in a function trim() that prints its trimmed argument.
