#!/usr/bin/env bash
# 128: When set -e does not stop
#
# set -e has many exceptions, and they surprise everyone. A failure does not
# stop the script when it is tested: in an if or while condition, left of &&
# or ||, or after !. That rule reaches into functions called from a test.
# And some commands hide a failure, such as `local x=$(cmd)`. Each case below
# runs in its own ( set -e; ... ) subshell, so the lesson itself keeps going.
#
# Run: ./run 128

echo "--- 1. a tested command does not stop the script"
( set -e; if false; then :; fi; false || true; echo "  still running" )

echo "--- 2. a function called in a condition ignores set -e inside it"
check() {
    false                     # should stop here...
    echo "  ...but check() went on past false"
}
( set -e; if check; then echo "  and check() succeeded"; fi )

echo "--- 3. local hides the status of \$( )"
use_local() {
    local value=$(false)      # the status is local's (0), not false's
    echo "  went on after local value=\$(false)"
}
( set -e; use_local )
split_local() {
    local value
    value=$(false)            # a plain assignment keeps the status: stops here
    echo "  never printed"
}
( set -e; split_local )
echo "  split_local stopped with status $?"

echo "--- 4. a && b as the LAST command of a function"
maybe_print() {
    [[ $1 == yes ]] && echo "  printing"
}
( set -e; maybe_print no; echo "  never printed" )
echo "  maybe_print no returned $?, which stopped the subshell"
maybe_print_fixed() {
    if [[ $1 == yes ]]; then echo "  printing"; fi
}
( set -e; maybe_print_fixed no; echo "  the if version is fine" )

echo "--- 5. ((count++)) when count is 0"
( set -e; count=0; ((count++)); echo "  never printed" )
echo "  ((count++)) gives the old value, 0, which counts as false: status $?"
( set -e; count=0; count=$((count + 1)); echo "  count=\$((count + 1)) is safe: $count" )

echo "--- 6. only the last command of a pipeline counts (pipefail, lesson 130)"
( set -e; false | true; echo "  went on after false | true" )

# ( set -e; split_local ) || echo "failed"   # PITFALL: the || makes the subshell a test, so set -e is off inside: "never printed" prints

# TRY IT: in use_local, write `local value` and `value=$(false)` on two lines.
