#!/usr/bin/env bash
# 170: Where am I? LINENO, FUNCNAME and caller
#
# $LINENO is the current line. The array FUNCNAME holds the function names on
# the call stack, the current one first, and BASH_SOURCE and BASH_LINENO
# hold the file and line of each call. `caller N` prints one frame. Together
# they give a stack trace, which an ERR trap can print when a command fails.
#
# Run: ./run 170

echo "this is line $LINENO"   # this is line 11

where() {
    echo "in ${FUNCNAME[0]}, called by ${FUNCNAME[1]} from line ${BASH_LINENO[0]}"
}
outer() { where; }
outer   # in where, called by outer from line 16

# Print every frame above the function that calls stack_trace.
stack_trace() {
    local i
    echo "stack trace:"
    for ((i = 1; i < ${#FUNCNAME[@]}; i++)); do
        echo "  ${FUNCNAME[i]} (${BASH_SOURCE[i]##*/}:${BASH_LINENO[i - 1]})"
    done
}
load_config() { parse_line "x = 1"; }
parse_line() { stack_trace; }
load_config
# stack trace:
#   parse_line (170_stack_traces.sh:28)
#   load_config (170_stack_traces.sh:27)
#   main (170_stack_traces.sh:29)

# caller does the same, a frame at a time: "LINE FUNCTION FILE".
show_caller() { caller 0; }
show_caller | sed 's|/.*/||'   # 37 main 170_stack_traces.sh

# An ERR trap runs whenever a command fails. With set -E, functions inherit
# it. Here it prints where the failure was, then the script carries on.
on_error() {
    echo "error: status $1 at line ${BASH_LINENO[0]} in ${FUNCNAME[1]}"
}
set -E
trap 'on_error $?' ERR
risky() {
    false   # this line fails
}
risky
trap - ERR
# error: status 1 at line 47 in risky
# error: status 1 at line 49 in main    (the call to risky failed as well)

# echo "${FUNCNAME[1]}" at the top level   # PITFALL: outside any function
#     # FUNCNAME is empty, so this prints an empty line

# TRY IT: add set -e (section 12) so the script stops after the first report.
