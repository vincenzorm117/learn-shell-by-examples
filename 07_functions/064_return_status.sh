#!/usr/bin/env bash
# 064: Return status, not return values
#
# `return N` ends a function with exit status N (0 to 255), like `exit` does
# for a script. Without it, the status is that of the last command. The
# status means success or failure, so a function can be used in if, && and
# ||. To hand back data, print it instead (lesson 066).
#
# Run: ./run 64

is_even() {
    (($1 % 2 == 0))         # the status of this is the function's status
}

if is_even 4; then echo "4 is even"; fi
is_even 7 || echo "7 is odd"

check_age() {
    if (($1 < 0)); then
        echo "error: negative age" >&2
        return 2
    fi
    (($1 >= 18))
}

check_age 30; echo "check_age 30: status $?"
check_age 9;  echo "check_age 9: status $?"
check_age -1; echo "check_age -1: status $?"

# The status is one byte, so it wraps around: 300 becomes 300 - 256 = 44.
big() { return 300; }
big; echo "return 300 gives status $?"

# add() { return $(($1 + $2)); }; total=$(add 2 3)   # PITFALL: total is empty: return prints nothing

# TRY IT: remove the return 2 line. What status does check_age -1 give now?
