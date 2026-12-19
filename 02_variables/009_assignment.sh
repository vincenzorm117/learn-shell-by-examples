#!/usr/bin/env bash
# 009: Assigning a variable
#
# name=value stores text in a variable, and $name reads it back. There must be
# no spaces around the =. Values are always strings: there is nothing to
# declare, and no types. Quote a value that contains spaces.
#
# Run: ./run 9

name=Ada
greeting="Hello there"
echo "$greeting, $name"

name=Grace               # assigning again replaces the value
echo "$greeting, $name"

count=3                  # still a string: the character 3
empty=                   # nothing after the = makes an empty string
echo "count is $count, empty is [$empty]"

first=one second=two     # several assignments can share a line
echo "$first $second"

# name = Ada             # PITFALL: "name: command not found": it runs a command called name
# greeting=Hello there   # PITFALL: "there: command not found" (lesson 014 explains why)

# TRY IT: assign a variable from another one, other=$name, then change name
# and print both. Does other follow the change?
