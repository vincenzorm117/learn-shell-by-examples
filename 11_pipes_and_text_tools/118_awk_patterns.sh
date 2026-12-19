#!/usr/bin/env bash
# 118: awk: patterns, BEGIN and END
#
# An awk program is a list of `pattern { action }` rules. The action runs for
# each line that matches the pattern: a /regex/, a comparison, or any test.
# With no pattern, it runs for every line; with no action, it prints the line.
# BEGIN runs before the first line and END after the last, which is where
# totals are printed. Variables start as 0 or "" with no declaration.
#
# Run: ./run 118

sales='north apples 30
south pears 12
north pears 8
east apples 25
south apples 5'

echo "--- pattern only"
awk '/pears/' <<<"$sales"                  # the two pears lines
awk '$3 >= 25' <<<"$sales"                 # lines with 25 or more
awk '$1 == "south" && $3 < 10' <<<"$sales" # south apples 5
awk 'NR == 2' <<<"$sales"                  # NR is the line number

echo "--- a sum"
awk '{ total += $3 } END { print "total:", total }' <<<"$sales"   # total: 80

echo "--- BEGIN for a header"
awk 'BEGIN { print "REGION AMOUNT" } $2 == "apples" { print $1, $3 }' <<<"$sales"

echo "--- sums per key, with an array"
# Arrays are indexed by strings. `for (k in a)` visits keys in no set order,
# so sort the output.
awk '{ by_region[$1] += $3 } END { for (r in by_region) print r, by_region[r] }' <<<"$sales" | sort

echo "--- counting and averaging"
awk '$2 == "apples" { n++; sum += $3 } END { print n, "sales, average", sum / n }' <<<"$sales"

echo "--- no lines at all"
awk '{ total += $1 } END { print total + 0 }' </dev/null   # 0: + 0 makes "" a number

# awk '$1 = "south"' <<<"$sales"   # PITFALL: one = assigns: every line prints, each now starting with south

# TRY IT: print only the first line for each region, with the idiom
# awk '!seen[$1]++'. Work out why it works.
