#!/usr/bin/env bash
# 164: A limit on parallel jobs in bash
#
# When the work is a shell function, xargs cannot run it. Start the jobs
# yourself, and once N are running, `wait -n` (bash 4.3 and newer) waits for
# any one of them to finish before starting the next. `jobs -pr` lists the
# pids of the jobs still running.
#
# Run: ./run 164

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

work() {
    sleep 0.2
    echo "item $1 done" >"$dir/$1.out"
}

limit=3
for item in 1 2 3 4 5 6 7; do
    while (($(jobs -pr | wc -l) >= limit)); do
        wait -n   # returns as soon as any one job finishes
    done
    work "$item" &
done
wait   # wait for the last few
cat "$dir"/*.out   # item 1 done, ... item 7 done, in name order

# wait -n also returns the status of the job that finished, so you can count
# failures as you go. bash 5.1 adds wait -n -p var, which also tells you its pid.
fail=0
for code in 0 1 0 2; do
    (sleep 0.1; exit "$code") &
done
for _ in 1 2 3 4; do
    wait -n || ((fail++))
done
echo "$fail jobs failed"   # 2 jobs failed

# work "$item" & ... without any limit   # PITFALL: with 10,000 items, you
#     # start 10,000 processes at once and the machine grinds to a halt

# TRY IT: print $(jobs -pr | wc -l) inside the loop to watch the count.
