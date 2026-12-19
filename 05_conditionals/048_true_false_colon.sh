#!/usr/bin/env bash
# 048: true, false and :
#
# `true` does nothing and succeeds, `false` does nothing and fails. `:` is an
# older name for true. They fill places where the syntax needs a command:
# an endless loop, an empty branch, or a file you want empty.
#
# Run: ./run 48

true;  echo "true: $?"
false; echo "false: $?"
:;     echo "colon: $?"

# An if branch cannot be empty, so : stands in for "do nothing".
name="Ada"
if [[ -n $name ]]; then
    :   # nothing to do yet
else
    echo "no name"
fi

# : ignores its arguments, but they are still expanded.
: "this text goes nowhere"
: "${greeting:=hello}"   # := sets greeting if it is unset (lesson 063)
echo "greeting is $greeting"

# A flag variable can hold the command to run.
verbose=true
if $verbose; then
    echo "verbose is on"
fi

# if [[ $verbose ]]; then ...   # PITFALL: verbose=false would pass too: -n "false" is true

# TRY IT: set verbose=false and run it again.
