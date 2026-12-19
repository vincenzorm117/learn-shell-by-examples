#!/usr/bin/env bash
# 124: paste, join and column
#
# paste puts lines from several inputs side by side, or with -s joins all the
# lines of one input into a single line. join merges two files on a shared
# key, like a database join; both must be sorted on that key. column -t lines
# up columns into a table for people to read.
#
# Run: ./run 124

dir=$(mktemp -d)
printf '%s\n' ada grace linus >"$dir/names"
printf '%s\n' 36 45 28 >"$dir/ages"

echo "--- paste: side by side, tab between"
paste "$dir/names" "$dir/ages"
paste -d, "$dir/names" "$dir/ages"           # ada,36 ...

echo "--- paste -s: one line"
paste -sd, - <"$dir/names"                    # ada,grace,linus
sum=$(seq 1 5 | paste -sd+ -)                 # the text 1+2+3+4+5
echo "$sum = $((sum))"                         # 1+2+3+4+5 = 15
# The - means stdin. GNU paste assumes it; macOS paste needs it.

echo "--- join on the first field"
printf '%s\n' "ada london" "grace new_york" "linus helsinki" >"$dir/cities"
printf '%s\n' "ada 36" "grace 45" "alan 41" >"$dir/age_of"
sort "$dir/cities" >"$dir/cities.sorted"
sort "$dir/age_of" >"$dir/age_of.sorted"
join "$dir/cities.sorted" "$dir/age_of.sorted"   # ada london 36, grace new_york 45
# Only keys in both files appear. -a 1 also keeps unmatched lines of file 1.
join -a 1 "$dir/cities.sorted" "$dir/age_of.sorted"

echo "--- column -t: a table"
printf '%s\n' "name age city" "ada 36 london" "grace 45 new_york" | column -t
printf '%s\n' "name,age" "ada,36" | column -t -s,   # -s sets the input separator

rm -rf "$dir"

# join "$dir/cities" "$dir/age_of"   # PITFALL: unsorted input: lines are silently missed (GNU join also warns)

# TRY IT: printf '%s\n' a b c d e f | paste - - -   (three columns per row)
