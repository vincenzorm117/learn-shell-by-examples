#!/usr/bin/env bash
# 044: && and ||
#
# `a && b` runs b only if a succeeded; `a || b` runs b only if a failed. They
# make short one-line ifs. But `a && b || c` is NOT if-else: c also runs when
# a succeeds and then b fails. Use a real if when b can fail.
#
# Run: ./run 44

ready=yes
[[ $ready == yes ]] && echo "&&: ran because the test succeeded"
[[ $ready == no ]] || echo "||: ran because the test failed"

# A common use: stop with a message when something is missing.
name="Ada"
[[ -n $name ]] || { echo "no name given"; exit 1; }   # { } groups commands
echo "hello, $name"

# The pitfall. The test succeeds, b fails, and c runs anyway.
[[ $name == Ada ]] && false || echo "|| ran even though the test succeeded"

# With a real if, the else part only runs when the test fails.
if [[ $name == Ada ]]; then
    false
else
    echo "this never runs"
fi

# The status of a list is that of the last command it ran.
true && false
echo "true && false gives status $?"
false || true
echo "false || true gives status $?"

# TRY IT: change `false` in the pitfall line to `echo b` and see when c runs.
