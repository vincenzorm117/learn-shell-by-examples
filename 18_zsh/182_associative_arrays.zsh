#!/usr/bin/env zsh
# 182: Associative arrays
#
# typeset -A makes an associative array (a map from keys to values), like
# bash's declare -A. The flags from lesson 181 get at its parts: (k) the keys,
# (v) the values, (kv) both. As in bash, the order of keys is not defined, so
# sort them with (ko) when the order matters.
#
# Run: ./run 182

typeset -A ages                 # bash: declare -A ages
ages=(ada 36 grace 85)          # key value key value ...
ages[linus]=54                  # one more key
print $ages[grace]              # 85
print $#ages                    # 3 keys

print ${(ko)ages}               # ada grace linus: keys, sorted
for name in ${(ko)ages}; do
    print "$name is $ages[$name]"
done

# for can take two variables at once, here a key and its value.
for name age in ${(kv)ages}; do
    print "$name=$age"
done | sort                     # sorted, because (kv) has no fixed order

# ${+var} is 1 if the variable (or key) is set, 0 if not.
(( ${+ages[ada]} )) && print "ada is there"
(( ${+ages[bob]} )) || print "bob is not"

unset 'ages[linus]'             # remove a key
print ${(ko)ages}               # ada grace

# Counting words: a map from each word to how many times it was seen.
text="to be or not to be"
typeset -A seen
for word in ${=text}; do
    (( seen[$word]++ ))
done
for word in ${(ko)seen}; do
    print "$word $seen[$word]"  # be 2, not 1, or 1, to 2
done

# The bash way of writing it works in zsh too (zsh 5.5 or newer).
typeset -A colors=([red]=ff0000 [green]=00ff00)
print $colors[green]            # 00ff00

# ages=(ada 36 grace)   # PITFALL: "bad set of key/value pairs for associative
#                       # array": the list needs an even number of words.

# TRY IT: print ${(Ov)ages} and ${(kv)ages}, and guess first what they show.
