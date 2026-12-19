#!/usr/bin/env bash
# 122: find
#
# find walks a folder tree and prints every path that passes its tests: -name
# (a glob, quoted so the shell leaves it alone), -type f or d, -mtime (age in
# days) and -size. Tests in a row must all pass; -o means "or". find lists
# paths in no particular order, so sort when the order matters. Always give a
# starting folder: GNU find assumes ".", but macOS find requires it.
#
# Run: ./run 122

dir=$(mktemp -d)
cd "$dir" || exit 1
mkdir -p src/lib docs
printf 'echo hi\n' >src/main.sh
printf 'echo lib\n' >src/lib/util.sh
printf '# notes\n' >docs/README.md
head -c 2000 /dev/zero >docs/big.bin           # a 2000-byte file
touch -t 202001010000 docs/README.md           # pretend it was last changed in 2020

echo "--- everything"
find . | sort
echo "--- -name"
find . -name '*.sh' | sort                     # ./src/lib/util.sh ./src/main.sh
echo "--- -type d: folders only"
find . -type d | sort
echo "--- -maxdepth: do not go deeper"
find . -maxdepth 2 -type f -name '*.sh'        # ./src/main.sh
echo "--- -mtime +30: changed more than 30 days ago"
find . -type f -mtime +30                      # ./docs/README.md
echo "--- -size +1000c: more than 1000 bytes (c means bytes)"
find . -type f -size +1000c                    # ./docs/big.bin
echo "--- -o: one test or the other, grouped with \\( \\)"
find . -type f \( -name '*.md' -o -name '*.bin' \) | sort
echo "--- ! negates a test"
find . -type f ! -name '*.sh' | sort

# -exec runs a command on what was found. With {} + it passes many paths to
# one command, like xargs (lesson 123). {} \; runs it once per path.
echo "--- -exec"
find . -name '*.sh' -exec wc -l {} + | sort

cd / && rm -rf "$dir"

# find . -name *.sh   # PITFALL: the shell expands *.sh first if it matches here, so find gets the wrong arguments

# TRY IT: add -delete at the end of a find command to delete what it finds.
# Run it without -delete first, every time, to see what would go.
