#!/usr/bin/env bash
# 113: grep: finding lines
#
# grep prints the lines that match a pattern. It reads files named as
# arguments, or stdin. A few options cover most daily use: -i ignores case,
# -v keeps the lines that do NOT match, -n adds line numbers and -c counts.
# Its status is 0 if a line matched, 1 if none did, and 2 on an error.
#
# Run: ./run 113

dir=$(mktemp -d)
cat >"$dir/log.txt" <<'TEXT'
INFO server started
WARN disk 85% full
INFO user ada logged in
ERROR cannot open config
info lower-case line
TEXT

grep INFO "$dir/log.txt"          # two lines: the pattern is case-sensitive
echo "--- -i"
grep -i info "$dir/log.txt"       # three lines
echo "--- -v"
grep -v INFO "$dir/log.txt"       # every line without INFO
echo "--- -n"
grep -n disk "$dir/log.txt"       # 2:WARN disk 85% full
echo "--- -c"
grep -c INFO "$dir/log.txt"       # 2
echo "--- options combine"
grep -vic info "$dir/log.txt"     # 2: lines without info in any case

# The pattern is a regular expression: ^ is the start of the line.
echo "--- regex"
grep '^ERROR' "$dir/log.txt"

# With more than one file, each line starts with its file name.
echo "WARN from another file" >"$dir/other.txt"
echo "--- two files"
(cd "$dir" && grep WARN log.txt other.txt)

# The status says whether anything matched.
grep -c PANIC "$dir/log.txt"      # prints 0 ...
echo "status: $?"                 # ... and fails with 1

rm -rf "$dir"

# grep "$dir/log.txt" ERROR   # PITFALL: pattern and file swapped: "grep: ERROR: No such file or directory"

# TRY IT: grep -n -i -v info, and work out the output before you run it.
