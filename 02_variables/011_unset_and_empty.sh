#!/usr/bin/env bash
# 011: Unset or empty
#
# A variable that was never assigned reads as an empty string, with no error.
# That hides typos, but sometimes you need to know the difference between
# "set to nothing" and "not set at all". `unset` removes a variable.
# ${var:-default} gives a fallback when a variable is unset or empty.
#
# Run: ./run 11

empty=""
echo "empty: [$empty]"           # []
echo "never set: [$never_set]"   # [] as well: no error, nothing at all

# [[ -v name ]] succeeds when the variable is set, even to "". (Lesson 040
# covers [[ ]], and lesson 044 the && and || after it.)
[[ -v empty ]] && echo "empty is set"
[[ -v never_set ]] || echo "never_set is not set"

unset empty                      # gone, as if never assigned
[[ -v empty ]] || echo "after unset, empty is not set"

# A default for unset or empty variables. The variable itself is not changed.
color=""
echo "color: ${color:-blue}"     # blue
color=red
echo "color: ${color:-blue}"     # red

# echo "Hello, $nmae"   # PITFALL: a typo; prints "Hello, " and carries on

# TRY IT: add `set -u` near the top. Now reading an unset variable is an error:
# "never_set: unbound variable", and the script stops there.
