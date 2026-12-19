#!/usr/bin/env bash
# 120: sort and uniq
#
# sort sorts lines: as text by default, -n as numbers, -r in reverse. -k picks
# the field to sort on and -t sets the field separator. uniq removes repeats
# that are NEXT to each other, so it nearly always comes after sort; uniq -c
# counts them. `sort | uniq -c | sort -rn` is the classic "how many of each".
#
# Run: ./run 120

# Text order puts 10 before 9; -n compares numbers.
printf '%s\n' 10 9 100 | sort          # 10 100 9
printf '%s\n' 10 9 100 | sort -n       # 9 10 100
printf '%s\n' 10 9 100 | sort -rn      # 100 10 9

echo "--- by a field"
scores='ada 36
grace 45
linus 28'
sort -k2 -n <<<"$scores"               # by the second field, as numbers

# With -t, fields are split on that character. -k2,2 means "field 2 only";
# -k2 alone means "from field 2 to the end of the line".
sort -t, -k2,2 -k1,1 <<<'b,x
a,y
c,x'                                   # b,x c,x a,y: by field 2, ties by field 1

echo "--- -u and uniq"
fruit='pear
apple
pear
fig
apple
pear'
sort -u <<<"$fruit"                    # apple fig pear
uniq <<<"$fruit"                       # unsorted: nothing is next to its twin
sort <<<"$fruit" | uniq -c             # counts, padded with spaces

# uniq -c pads its count differently on Linux and macOS. If the exact text
# matters, tidy it up with awk.
echo "--- how many of each, most first"
sort <<<"$fruit" | uniq -c | sort -rn | awk '{ print $2, $1 }'   # pear 3, apple 2, fig 1

# sort's text order depends on the locale (LANG, LC_ALL). For a stable order
# everywhere, such as in tests, use LC_ALL=C: then upper case comes first.
printf '%s\n' b B a A | LC_ALL=C sort   # A B a b

# sort file > file   # PITFALL: the shell empties file before sort reads it; use sort -o file file

# TRY IT: list the words in this lesson by how often they appear:
# tr -cs 'A-Za-z' '\n' < 11_pipes_and_text_tools/120_sort_and_uniq.sh | sort | uniq -c | sort -rn | head
