#!/usr/bin/env bash
# 130: set -o pipefail
#
# A pipeline's status is that of its last command (lesson 112), so set -e
# does not notice when an earlier part fails. With `set -o pipefail`, the
# pipeline fails if any part fails: its status is that of the last part that
# failed. Most of the time this is what you want.
#
# Run: ./run 130

echo "--- without pipefail"
cat /no/such/file 2>/dev/null | sort
echo "status: $?"                         # 0: sort's

set -o pipefail
echo "--- with pipefail"
cat /no/such/file 2>/dev/null | sort
echo "status: $?"                         # 1: cat's

# The rightmost failure wins.
(exit 2) | (exit 3) | true
echo "status: $?"                         # 3

# The catch: commands that "fail" for normal reasons. grep finds nothing...
printf 'a\nb\n' | grep x | wc -l | tr -d ' '
echo "status: $?"                         # 1, though the count (0) is right
# ...so say that no match is fine.
printf 'a\nb\n' | { grep x || true; } | wc -l | tr -d ' '
echo "status: $?"                         # 0

# head stops reading early. The writer may then be killed by SIGPIPE
# (status 141), depending on timing and on how much it writes.
seq 1 100000 | head -n 1
echo "status: $? (often 141 = 128 + 13, SIGPIPE)"

# set -e; n=$(grep x file | wc -l)   # PITFALL: with pipefail, no match makes grep fail, and the script stops

# TRY IT: put `set -o pipefail` at the top, before the first pipeline.
