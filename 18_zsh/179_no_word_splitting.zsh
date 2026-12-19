#!/usr/bin/env zsh
# 179: No word splitting by default
#
# In bash, an unquoted $var is split into words and each word is globbed,
# which is why bash code quotes everything. zsh does neither: $var is always
# one word, spaces and stars included. When you do want splitting, ask for it
# with ${=var}. To use a variable's value as a glob pattern, write ${~var}.
#
# Run: ./run 179

count() { print "$# argument(s)" }

words="one two three"
count $words              # 1 argument(s)   (bash would give 3)
count ${=words}           # 3 argument(s)   (= splits on spaces, like bash)

for w in ${=words}; do
    print "word: $w"
done

pattern="*.txt"
print $pattern            # *.txt: not globbed, printed as is

pat="a*"
[[ abc == $pat ]] && print "matched" || print "no match"    # no match
[[ abc == ${~pat} ]] && print "matched" || print "no match" # matched
# (bash is the other way round: unquoted $pat is a pattern, "$pat" is text)

# An empty unquoted variable still vanishes, as in bash.
empty=""
count $empty              # 0 argument(s)
count "$empty"            # 1 argument(s)

# Command substitution IS split on spaces and newlines, as in bash.
count $(print a b c)      # 3 argument(s)
count "$(print a b c)"    # 1 argument(s)

# Quoting is harmless in zsh, so code that must also run in bash should still
# quote: "$var" means the same thing in both shells.

# TRY IT: set words="  lots   of    spaces  " and compare count ${=words}
# with count $words.
