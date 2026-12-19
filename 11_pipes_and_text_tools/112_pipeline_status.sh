#!/usr/bin/env bash
# 112: The exit status of a pipeline
#
# A pipeline's status is the status of its LAST command, so a failure earlier
# in the chain is hidden. Bash keeps every part's status in the array
# PIPESTATUS, which is overwritten by the next command, so copy it at once.
# `set -o pipefail` (lesson 130) changes the rule for the whole script.
#
# Run: ./run 112

# cat fails (no such file), but sort succeeds, so the pipeline "succeeds".
cat /no/such/file 2>/dev/null | sort
echo "status: $?"                       # 0

# PIPESTATUS has one status per command, left to right.
cat /no/such/file 2>/dev/null | sort
echo "statuses: ${PIPESTATUS[*]}"       # 1 0

# Copy it straight away: any command, even echo, replaces it.
false | true | false
statuses=("${PIPESTATUS[@]}")
echo "first: ${statuses[0]}, second: ${statuses[1]}, third: ${statuses[2]}"

# ! in front of a pipeline flips its status.
if ! printf 'apple\n' | grep -q pear; then # -q: quiet (lesson 114)
    echo "no pear"
fi

# echo "${PIPESTATUS[*]}"; echo "${PIPESTATUS[*]}"   # PITFALL: the second echo prints 0: it sees the first echo's status

# TRY IT: run `false | true; echo "$?"` with `set -o pipefail` first.
