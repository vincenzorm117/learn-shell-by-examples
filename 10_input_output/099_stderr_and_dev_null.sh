#!/usr/bin/env bash
# 099: Redirecting stderr, and /dev/null
#
# Each stream has a number, its file descriptor: 0 is stdin, 1 is stdout and
# 2 is stderr. > is short for 1>, so 2> file redirects error messages. The
# special file /dev/null throws away everything written to it, and reading
# from it gives nothing at all.
#
# Run: ./run 99

dir=$(mktemp -d)

report() {
    echo "result: 42"
    echo "warning: low disk space" >&2
}

report 2>"$dir/errors.txt"          # only "result: 42" appears
echo "saved: $(cat "$dir/errors.txt")"   # saved: warning: low disk space

report 2>/dev/null                  # result: 42, and the warning is gone
report >/dev/null                   # only the warning (on stderr) is shown

# Asking a question without printing the answer: is grep installed?
if command -v grep >/dev/null; then
    echo "grep is installed"
fi

cat </dev/null                      # prints nothing: /dev/null is empty
echo "cat finished with $?"         # cat finished with 0

rm -rf "$dir"

# report 2 >/dev/null   # PITFALL: with a space, 2 is an argument to report, and stdout is what is hidden

# TRY IT: run ./run 99 2>/dev/null. Which lines disappear?
