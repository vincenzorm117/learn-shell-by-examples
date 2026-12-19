#!/usr/bin/env bash
# 156: Background jobs
#
# A command ending in & runs in the background: the shell starts it and moves
# on at once, without waiting. `wait` with no arguments waits until every
# background job has finished. Without it, a script can end, or read a
# result, before its jobs are done.
#
# Run: ./run 156

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

slow_square() {
    sleep 0.3
    echo $(($1 * $1)) >"$dir/$1.out"
}

start=$EPOCHREALTIME   # the time in seconds, with microseconds (bash 5.0+)
slow_square 3 &
slow_square 4 &
slow_square 5 &
echo "three jobs started"   # printed at once, before any job is done
wait
echo "all jobs finished"

cat "$dir"/*.out   # 9, 16, 25: the glob sorts the names, not the finish times
end=$EPOCHREALTIME
ms=$(( (10#${end//[!0-9]/} - 10#${start//[!0-9]/}) / 1000 ))   # drop the dot: microseconds
echo "took about $ms ms, not 900"   # a bit over 300: the three sleeps overlapped

# { sleep 0.3; echo late; } &   # PITFALL: without a `wait`, the script may end
#                               # first and "late" appears after your prompt

# TRY IT: remove the `wait` and see which results are there for cat.
