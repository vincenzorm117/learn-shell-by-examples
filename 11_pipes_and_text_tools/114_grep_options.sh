#!/usr/bin/env bash
# 114: grep: -o, -E, -w and -q
#
# -o prints only the matching part of each line, one match per line. -E turns
# on extended regular expressions, where + ? | ( ) {n} work without
# backslashes. -w matches whole words only. -q prints nothing: you only want
# the status, usually in an `if`.
#
# Run: ./run 114

text='order 12 shipped to box 7, order 345 waiting
catalog lists 3 items'

echo "--- -o: every number"
grep -oE '[0-9]+' <<<"$text"            # 12, 7, 345, 3

echo "--- -E: one word or another"
grep -E 'shipped|catalog' <<<"$text"    # both lines

echo "--- -w: cat as a whole word"
printf '%s\n' "cat" "catalog" "the cat sat" | grep -w cat   # cat, the cat sat

echo "--- -q: just the answer"
if grep -q waiting <<<"$text"; then
    echo "something is waiting"
fi

# -o and -c together count lines, not matches. Count matches with wc -l.
echo "--- counting"
grep -cE '[0-9]+' <<<"$text"               # 2 lines contain a number
grep -oE '[0-9]+' <<<"$text" | wc -l       # 4 numbers (macOS pads this with spaces)

# -e marks a pattern, which helps when the pattern starts with a dash.
printf '%s\n' "-v is an option" | grep -e -v

# grep '[0-9]+' <<<"$text"   # PITFALL: without -E, + is a plain character here: this prints nothing
# grep -P '\d+'              # PITFALL: -P (Perl regex) is GNU only: macOS grep says "invalid option"

# TRY IT: print just the words that start with "s", with grep -ow 's[a-z]*'.
# What changes without the -w?
