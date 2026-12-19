#!/usr/bin/env bash
# 060: Defining functions
#
# `name() { commands; }` defines a function. Calling it looks exactly like
# running a command. It must be defined before the line that calls it runs,
# so scripts usually put their functions at the top.
#
# Run: ./run 60

say_hello() {
    echo "Hello from a function"
}

say_hello
say_hello      # call it as often as you like

# The `function` keyword is another way to write it.
function say_bye {
    echo "Bye from a function"
}
say_bye

# A one-liner needs a ; (or newline) before the closing brace.
shout() { echo "HEY"; }
shout

# type shows what a name is.
type shout

# too_early; too_early() { echo hi; }   # PITFALL: "too_early: command not found": not defined yet

# TRY IT: define say_hello a second time, lower down. Which one runs after?
