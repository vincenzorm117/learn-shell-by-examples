#!/usr/bin/env bash
# 100: Both streams, 2>&1, and the order of redirections
#
# 2>&1 means "make stderr go wherever stdout goes RIGHT NOW". Redirections are
# done from left to right, so > file 2>&1 puts both into the file, while
# 2>&1 > file sends stderr to the old stdout (your terminal) and only stdout
# into the file. &> file is bash's short way to send both.
#
# Run: ./run 100

dir=$(mktemp -d)

report() {
    echo "result"
    echo "warning" >&2
}

report >"$dir/all.txt" 2>&1         # both go into the file
cat "$dir/all.txt"                  # result, warning

report &>"$dir/all2.txt"            # the same, shorter
cat "$dir/all2.txt"                 # result, warning

report 2>&1 | tr a-z A-Z            # RESULT, WARNING: both go down the pipe
report |& tr a-z A-Z                # RESULT, WARNING: |& is short for 2>&1 |

echo "--- the wrong order:"
report 2>&1 >"$dir/only_out.txt"    # prints "warning" here, on the terminal
cat "$dir/only_out.txt"             # result

# Only stderr into a pipe, stdout thrown away: the order does the trick.
report 2>&1 >/dev/null | tr a-z A-Z # WARNING

rm -rf "$dir"

# TRY IT: send stdout to out.txt and stderr to err.txt in one command, inside
# a mktemp -d folder.
