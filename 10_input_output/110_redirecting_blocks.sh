#!/usr/bin/env bash
# 110: Redirecting a whole block
#
# { ...; } groups commands so one redirection applies to all of them. Loops
# and functions can be redirected the same way. The file is opened once, which
# is faster and simpler than >> on every line.
#
# Run: ./run 110

dir=$(mktemp -d)

{
    echo "Report"
    echo "------"
    printf '%s items\n' 3
} >"$dir/report.txt"
cat "$dir/report.txt"

# A loop's output, redirected after done.
for n in 1 2 3; do
    echo "line $n"
done >"$dir/lines.txt"
cat "$dir/lines.txt"            # line 1, line 2, line 3

# Input works too: read the first two lines of a file.
{
    read -r title
    read -r underline
} <"$dir/report.txt"
echo "title: $title ($underline)"   # title: Report (------)

rm -rf "$dir"

# { echo a; echo b } >file   # PITFALL: syntax error: the } needs a ; or a newline before it

# TRY IT: write the block with ( ) instead of { }. The output is the same,
# but a variable set inside is lost afterwards: ( ) is a subshell.
