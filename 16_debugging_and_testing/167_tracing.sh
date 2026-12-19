#!/usr/bin/env bash
# 167: Tracing with set -x
#
# `set -x` prints every command to stderr before it runs, after expansion,
# so you see the real values. Each trace line starts with $PS4, "+ " by
# default. Put the script name, line and function in PS4 to know where a
# line came from. `set +x` turns tracing off again.
#
# Run: ./run 167

greet() {
    local name=$1
    echo "hello, $name"
}

set -x
total=$((2 + 3))
greet "Ada Lovelace"
set +x
# On stderr (with "hello, Ada Lovelace" on stdout before the last line):
# + total=5
# + greet 'Ada Lovelace'
# + local 'name=Ada Lovelace'
# + echo 'hello, Ada Lovelace'
# + set +x

# A more useful prefix. The single quotes matter: PS4 is expanded anew for
# every line traced.
PS4='+ ${BASH_SOURCE[0]##*/}:${LINENO} ${FUNCNAME[0]:-main}: '
set -x
greet Bob
set +x
# + 167_tracing.sh:31 main: greet Bob
# + 167_tracing.sh:12 greet: local name=Bob
# + 167_tracing.sh:13 greet: echo 'hello, Bob'
# + 167_tracing.sh:32 main: set +x

# Trace only part of a script by tracing in a subshell: no set +x needed.
(set -x; echo "only this is traced")

# You can also trace a whole script from outside: bash -x script.sh

# BASH_XTRACEFD=3 with exec 3>trace.log sends the trace into a file instead.

# set -x; secret=$(cat token.txt)   # PITFALL: the trace prints your secrets;
#                                   # turn tracing off around them

# TRY IT: run `bash -x 01_getting_started/004_printf.sh`.
