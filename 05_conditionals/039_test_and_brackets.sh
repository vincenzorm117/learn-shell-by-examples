#!/usr/bin/env bash
# 039: test and [ ]
#
# `test` is a command that checks a condition and sets its exit status. `[` is
# the same command under another name, and wants `]` as its last argument.
# Because [ is a command, it needs spaces around it and every argument, and
# the variables inside need quotes.
#
# Run: ./run 39

name="Ada"

if test "$name" = "Ada"; then
    echo "test says: it is Ada"
fi

if [ "$name" = "Ada" ]; then
    echo "[ ] says: it is Ada"
fi

# [ is really a command: run it on its own and look at $?.
[ "$name" = "Bob" ]
echo "status of [ \"\$name\" = \"Bob\" ]: $?"

# Why the quotes matter: an empty variable vanishes without them.
empty=""
if [ "$empty" = "" ]; then
    echo "quoted: the variable is empty"
fi

# if ["$name" = "Ada"]; then echo yes; fi   # PITFALL: "[Ada: command not found": no space after [
# if [ $empty = "" ]; then echo yes; fi     # PITFALL: "unary operator expected": unquoted, $empty disappears

# TRY IT: run `type [` and `type test` to see that both are shell builtins.
