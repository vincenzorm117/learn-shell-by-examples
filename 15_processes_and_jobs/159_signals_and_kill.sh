#!/usr/bin/env bash
# 159: Signals and kill
#
# kill sends a signal to a process. TERM (the default) asks it to stop, INT is
# what Ctrl-C sends, HUP was a hung-up terminal, and KILL cannot be caught or
# ignored. A process killed by signal N exits with status 128+N. `kill -0`
# sends nothing: it only checks that the process exists.
#
# Run: ./run 159

kill -l TERM INT HUP KILL   # the numbers: 15, 2, 1, 9 on lines of their own

sleep 10 &
pid=$!
kill -0 "$pid" && echo "job is running"
kill "$pid"               # the same as kill -TERM "$pid"
wait "$pid"
echo "status after TERM: $?"   # 143 = 128 + 15
kill -0 "$pid" 2>/dev/null || echo "job is gone"

sleep 10 &
pid=$!
kill -KILL "$pid"
wait "$pid" 2>/dev/null   # hides the "Killed" line that bash prints about it
echo "status after KILL: $?"   # 137 = 128 + 9

# Turn a status back into a signal name.
status=143
if ((status > 128)); then
    echo "killed by SIG$(kill -l $((status - 128)))"   # killed by SIGTERM
fi

# kill -9 "$pid"   # PITFALL as a first resort: the process gets no chance to
#                  # clean up (temp files, half-written output). Try TERM first

# Note: a script's background jobs ignore INT, so kill -INT does nothing to
# them. Use TERM.

# TRY IT: run `sleep 100` in your terminal and stop it with Ctrl-C, then
# `echo $?`.
