#!/usr/bin/env bash
# 030: (( )) as a test
#
# (( expression )), with no $ in front, is a command. It works out the
# expression and succeeds (status 0) if the result is not zero, and fails
# (status 1) if it is zero. That makes it the natural way to compare numbers
# in an `if` or with &&. Note the flip: a true result is status 0.
#
# Run: ./run 30

x=5
(( x > 3 ))
echo "x > 3 gives status $?"     # 0: true
(( x > 10 ))
echo "x > 10 gives status $?"    # 1: false

# && runs the next command only if the first one succeeded (lesson 044), and
# if runs its block when the command succeeds (lesson 038).
(( x % 2 == 1 )) && echo "x is odd"
if (( x >= 1 && x <= 10 )); then
    echo "x is between 1 and 10"
fi

# Inside (( )): == != < <= > >=, and && || ! to combine.
(( !(x == 4) )) && echo "x is not 4"

(( 0 ))
echo "(( 0 )) gives status $?"   # 1
(( 42 ))
echo "(( 42 )) gives status $?"  # 0

# if (( x = 4 )); then ...   # PITFALL: = assigns, it does not compare. x becomes
#                            #   4, which is not 0, so the test is always true

# TRY IT: set x=0 and run (( x++ )). Its status is 1, because x++ gives the
# old value, 0. With set -e (lesson 127) that would stop the script.
