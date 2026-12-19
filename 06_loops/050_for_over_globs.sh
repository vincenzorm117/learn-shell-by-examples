#!/usr/bin/env bash
# 050: for over files
#
# A glob such as *.txt expands to the matching file names, sorted, each one a
# single word even if it has spaces. That makes `for f in *.txt` the safe way
# to loop over files. But when nothing matches, the glob is left as it is, and
# the loop runs once with the pattern itself.
#
# Run: ./run 50

dir=$(mktemp -d)
cd "$dir" || exit 1
touch "a.txt" "b c.txt" "notes.md"

for f in *.txt; do
    echo "text file: $f"     # "b c.txt" stays one name
done

# The pitfall: no .csv files, so f is the text "*.csv".
for f in *.csv; do
    echo "csv file: $f"
done

# Fix 1: skip names that do not exist.
for f in *.csv; do
    [[ -e $f ]] || continue   # continue: on to the next one (lesson 054)
    echo "csv file: $f"
done

# Fix 2: nullglob makes a glob with no matches expand to nothing.
shopt -s nullglob
for f in *.csv; do
    echo "csv file: $f"
done
shopt -u nullglob
echo "done with the csv files"

cd / && rm -rf "$dir"

# for f in $(ls *.txt); do   # PITFALL: "b c.txt" is split into "b" and "c.txt"

# TRY IT: loop over * instead of *.txt. Are folders included?
