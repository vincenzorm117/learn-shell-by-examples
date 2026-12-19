#!/usr/bin/env bash
# 132: Reporting failures with trap ERR
#
# `trap 'commands' ERR` runs whenever a command fails, under the same rules as
# set -e (commands in a test do not count). It can report WHERE things went
# wrong: $LINENO is the line, $BASH_COMMAND the command that failed. Functions
# and subshells do not inherit the ERR trap unless you also `set -E`.
#
# Run: ./run 132

report() {
    echo "  error: status $1 at line $2: $3"
}
trap 'report $? $LINENO "$BASH_COMMAND"' ERR

echo "--- a failing command at the top level"
ls /no/such/folder 2>/dev/null
echo "  the script goes on: ERR reports, it does not stop (set -e would)"

echo "--- a test does not count"
if ! grep -q x <<<"abc"; then echo "  no x, and no report"; fi

echo "--- inside a function, without set -E"
work() {
    false                       # not reported: the trap is not inherited
    echo "  work goes on"
}
work

echo "--- inside a function, with set -E"
set -E
work                            # now the false inside is reported

trap - ERR                      # trap - removes a trap

# The usual pairing, as in lesson 136:
#   set -eE
#   trap 'echo "error at line $LINENO: $BASH_COMMAND" >&2' ERR
# The report is printed, then set -e stops the script.

# trap "report $? $LINENO" ERR   # PITFALL: double quotes fill in $? and $LINENO now, so every report shows this line

# TRY IT: add `set -e` after `set -E` and a `false` after it, and watch the
# report come just before the script stops.
