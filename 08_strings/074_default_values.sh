#!/usr/bin/env bash
# 074: Default values
#
# ${var:-default} gives the default when var is unset or empty, and the value
# of var otherwise. var itself is not changed. Without the colon, ${var-default}
# uses the default only when var is unset: an empty value is kept.
#
# Run: ./run 74

name=""
echo "Hello, ${name:-stranger}"    # Hello, stranger
echo "name is still [$name]"       # name is still []
name="Ada"
echo "Hello, ${name:-stranger}"    # Hello, Ada

# With and without the colon.
empty=""
echo "[${empty:-default}]"     # [default]: empty counts as missing
echo "[${empty-default}]"      # []: it is set, so no default
unset empty
echo "[${empty-default}]"      # [default]: now it is unset

# The most common use: an optional argument.
greeting=${1:-hi}
echo "greeting: $greeting"     # greeting: hi (with no arguments)

# TRY IT: run ./run 74 hello, then ./run 74 "" and explain the difference you
# would see if the lesson used ${1-hi} instead.
