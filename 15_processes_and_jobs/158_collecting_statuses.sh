#!/usr/bin/env bash
# 158: The exit status of every job
#
# To check several jobs, keep each pid in an array, then wait for them one
# by one. Waiting in start order is fine: a job that finished early keeps its
# status until you wait for it.
#
# Run: ./run 158

fetch() {
    sleep "0.$((RANDOM % 3 + 1))"   # 0.1 to 0.3 seconds: the finish order varies
    [[ $1 != broken* ]]             # fails for names starting with "broken"
}

names=(alpha broken-link gamma broken-image)
pids=()
for name in "${names[@]}"; do
    fetch "$name" &
    pids+=("$!")
done

failures=0
for i in "${!pids[@]}"; do
    if wait "${pids[i]}"; then
        echo "ok:     ${names[i]}"
    else
        echo "failed: ${names[i]}"
        ((failures++))
    fi
done
echo "$failures of ${#names[@]} failed"   # 2 of 4 failed

# The lines come out in start order, whatever order the jobs finished in.

# fetch a & fetch b & wait   # PITFALL: a bare `wait` always returns 0 here,
#                            # even when jobs failed

# TRY IT: make the script exit with status 1 when any job failed.
