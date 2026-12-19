#!/usr/bin/env bash
# 086: Comparing and sorting strings
#
# Inside [[ ]], == and != compare strings and < and > compare their order.
# Order depends on your locale, so to sort the same way everywhere, use sort
# with LC_ALL=C, which compares bytes: upper case comes before lower case.
#
# Run: ./run 86

a="apple"
b="banana"
[[ $a != "$b" ]] && echo "$a and $b differ"
[[ $a < "$b" ]] && echo "$a sorts before $b"

# Strings that look like numbers are still compared as text.
[[ 10 < 9 ]] && echo "as text, 10 comes before 9"
((10 < 9)) || echo "as numbers, it does not"

# Sorting lines.
printf '%s\n' pear Apple banana | LC_ALL=C sort     # Apple banana pear
printf '%s\n' 10 9 100 | sort -n                    # 9 10 100
printf '%s\n' b a c | sort -r                       # c b a

# [ "$a" < "$b" ]   # PITFALL: in [ ], < is a redirection: "banana: No such file or directory"

# TRY IT: sort pear Apple banana without LC_ALL=C. Does Apple still come first?
