#!/usr/bin/env bash
# 153: Comparing files
#
# `cmp -s a b` answers one question, quietly, with its exit status: are the
# two files the same, byte for byte? `diff` shows what differs, line by line.
# Both exit 0 for the same, 1 for different and 2 for trouble, such as a
# missing file.
#
# Run: ./run 153

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1
printf 'one\ntwo\nthree\n' >a.txt
printf 'one\ntwo\nthree\n' >b.txt
printf 'one\n2\nthree\nfour\n' >c.txt

if cmp -s a.txt b.txt; then echo "a.txt and b.txt are the same"; fi
cmp -s a.txt c.txt || echo "a.txt and c.txt differ"
cmp -s a.txt missing.txt
echo "status for a missing file: $?"   # 2

diff a.txt c.txt
# 2c2         line 2 was changed into line 2
# < two       lines from a.txt
# ---
# > 2         lines from c.txt
# 3a4         after line 3, add line 4
# > four
echo "diff status: $?"   # 1

# -u is the unified format of patches and git. Its first two lines hold file
# names and times; tail -n +3 starts from line 3 to skip them.
diff -u a.txt c.txt | tail -n +3
# @@ -1,3 +1,4 @@
#  one
# -two
# +2
#  three
# +four

# Whole folders: -r goes into subfolders, -q only names what differs.
mkdir v1 v2
cp a.txt v1/x.txt
cp c.txt v2/x.txt
cp a.txt v1/only.txt
diff -rq v1 v2
# Only in v1: only.txt
# Files v1/x.txt and v2/x.txt differ
echo "folders differ: status $?"   # folders differ: status 1

# if diff a.txt b.txt; then   # PITFALL: works, but prints every difference
#                             # too; use cmp -s (or diff -q) to only ask

# TRY IT: compare two folders you have, such as two copies of a project.
