#!/usr/bin/env bash
# 157: Waiting for one job
#
# $! holds the process id (pid) of the last background job. `wait PID` waits
# for that one job, and its exit status becomes wait's status. That is how
# you find out whether a background job worked.
#
# Run: ./run 157

check_disk() {
    sleep 0.2
    echo "disk checked"
    return 3   # pretend it found a problem
}

check_disk &
pid=$!
echo "started job $pid"   # the number differs every time

echo "doing other work meanwhile"
if wait "$pid"; then
    echo "job worked"
else
    echo "job failed with status $?"   # job failed with status 3
fi

# wait on a pid that is not your own child is an error, status 127.
wait 999999 2>/dev/null
echo "wait on a stranger: $?"   # wait on a stranger: 127

# pid=$!; cmd2 &; wait "$pid"   # fine. But:
# cmd1 & cmd2 & wait "$!"       # PITFALL: $! is now cmd2's pid; cmd1's
#                               # status is lost. Save $! right after each &

# TRY IT: change `return 3` to `return 0`.
