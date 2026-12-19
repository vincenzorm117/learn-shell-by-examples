#!/usr/bin/env bash
# 160: Catching signals with trap
#
# `trap 'commands' INT TERM` runs the commands when the signal arrives, instead
# of dying at once. Use it to clean up, then exit with 128+N so the caller
# still learns what happened. Bash only runs a trap between commands: while a
# long command runs in the foreground, the trap waits for it to finish.
#
# Run: ./run 160

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

# A worker that cleans up when stopped. It runs as a separate bash so that we
# can stop it from here.
cat >"$dir/worker.sh" <<'WORKER'
trap 'echo "worker: got TERM, cleaning up"; rm -f "$1/partial"; exit 143' TERM
trap 'echo "worker: got INT"; exit 130' INT
echo data >"$1/partial"
echo "worker: started"
sleep 5 &
wait $!   # wait can be interrupted by a signal, a foreground sleep cannot
echo "worker: never reached"
WORKER

"$BASH" "$dir/worker.sh" "$dir" &   # $BASH: the bash running this script
pid=$!
sleep 0.3   # give it time to set its traps
kill -TERM "$pid"
wait "$pid"
echo "worker status: $?"   # 143
[[ -e $dir/partial ]] || echo "partial file was removed"

# `trap - TERM` puts the default back; `trap '' TERM` ignores the signal.
trap '' TERM
kill -TERM $$   # $$ is this script's own pid
echo "still alive: TERM is ignored"
trap - TERM

# Output, in order: worker: started / worker: got TERM, cleaning up /
# worker status: 143 / partial file was removed / still alive: TERM is ignored

# trap 'rm -f "$tmp"' INT TERM   # PITFALL: without `exit` in the trap, the
#                                # script carries on after Ctrl-C

# TRY IT: replace `sleep 5 & wait $!` with a plain `sleep 5` and watch the
# trap wait for the sleep to end.
