#!/usr/bin/env bash
# 133: Tracing with set -x and PS4
#
# `set -x` (xtrace) prints each command to stderr before it runs, after
# expansion, so you see the real values. `set +x` turns it off. Each trace
# line starts with $PS4, "+ " by default; set PS4 to add the file, line and
# function. `bash -x script.sh` traces a whole script without editing it.
#
# Run: ./run 133

name="Ada Lovelace"
files=(a.txt "b c.txt")

set -x
echo "hello, $name"             # traced as: + echo 'hello, Ada Lovelace'
ls "${files[@]}" 2>/dev/null    # the quoting shows the real arguments
set +x

# A more useful prompt: script name, line number and function.
PS4='+ ${BASH_SOURCE##*/}:${LINENO}:${FUNCNAME[0]:-main}: '
greet() {
    local who=$1
    echo "hi, $who"
}
set -x
greet "$name"
count=$(( 2 + 3 ))              # trace shows count=5
set +x

# Trace only one part, in a subshell, so nothing has to be turned off.
( set -x; echo "traced" )
echo "not traced"

# Send the trace somewhere else with BASH_XTRACEFD, such as a log file:
#   exec 9>trace.log; BASH_XTRACEFD=9; set -x

# PS4="+ $LINENO: "   # PITFALL: double quotes fill in $LINENO once, now: every trace line shows the same number

# TRY IT: run `bash -x 01_getting_started/004_printf.sh` from the top folder.
