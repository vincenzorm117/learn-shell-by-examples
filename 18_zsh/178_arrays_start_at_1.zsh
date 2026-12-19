#!/usr/bin/env zsh
# 178: Arrays start at 1
#
# zsh arrays are created the same way as in bash, but the first element is
# number 1, and a plain $fruits gives all the elements, not just the first.
# No braces are needed either: $fruits[2] works. The bash forms, such as
# "${fruits[@]}", still work, which helps when you copy code across.
#
# Run: ./run 178

fruits=(apple banana cherry)
print $fruits[1]          # apple   (bash: ${fruits[0]})
print $fruits[-1]         # cherry  (negative numbers count from the end)
print $fruits             # apple banana cherry   (bash: "${fruits[@]}")
print $#fruits            # 3       (bash: ${#fruits[@]})
print $fruits[2,3]        # banana cherry: a slice, both ends included

fruits+=(date)            # appending is the same as in bash
for fruit in $fruits; do
    print -- "- $fruit"   # -- because print would read "- ..." as options
done

# An unquoted $array drops empty elements. Quote it with [@] to keep them.
mixed=(one "" three)
printf '[%s]' $mixed; print              # [one][three]
printf '[%s]' "${mixed[@]}"; print       # [one][][three]
printf '[%s]' "$mixed"; print            # [one  three]: one word, joined by spaces

# print "[$fruits[0]]"   # PITFALL: prints [] with no error: there is no
#                        # element 0, so a translated bash loop skips one.

# TRY IT: print $fruits[2,-1] and guess first what it shows.
