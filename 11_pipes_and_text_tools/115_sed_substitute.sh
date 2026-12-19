#!/usr/bin/env bash
# 115: sed: search and replace
#
# sed edits a stream of lines. Its most used command is s/old/new/, which
# replaces the first match on each line; add g to replace them all. Use -E for
# extended regular expressions, where (groups) are remembered and \1 puts
# them back. & in the replacement stands for the whole match.
#
# Run: ./run 115

echo "a cat and a cat" | sed 's/cat/dog/'      # a dog and a cat
echo "a cat and a cat" | sed 's/cat/dog/g'     # a dog and a dog

# Any character can be the delimiter, which helps with paths.
echo "/usr/local/bin" | sed 's|/usr/local|/opt|'    # /opt/bin

# & is whatever matched.
echo "price 42" | sed -E 's/[0-9]+/[&]/'       # price [42]

# Groups: swap "last, first" into "first last".
echo "Lovelace, Ada" | sed -E 's/([A-Za-z]+), ([A-Za-z]+)/\2 \1/'   # Ada Lovelace

# Several edits in one run, with -e before each.
echo "one two" | sed -e 's/one/1/' -e 's/two/2/'   # 1 2

# Shell variables go in double quotes. Choose a delimiter that is not in them.
name="Grace"
echo "Hello, NAME" | sed "s/NAME/$name/"       # Hello, Grace

# Same job, without sed: for a single string in a variable, bash's own
# ${var//old/new} (the parameter expansion lessons) is simpler and faster.
line="a cat and a cat"
echo "${line//cat/dog}"

# echo "x" | sed 's/x/a\tb/'   # PITFALL: not POSIX: GNU sed prints a tab, older macOS sed prints "atb"
# sed 's/cat/dog/I'            # PITFALL: the I flag (ignore case) is not POSIX: older macOS sed says "bad flag in substitute command"

# TRY IT: what does echo "aaa" | sed 's/a*/X/g' print? And sed 's/a/X/2'?
