#!/usr/bin/env bash
# 136: A strict-mode template
#
# Many scripts start with the same few lines, often called "strict mode":
# stop on errors (-e), on unset variables (-u) and on failures inside
# pipelines (pipefail), report where it failed, and clean up on exit. It
# catches many bugs early, but it is not magic: lessons 128 and 130 showed
# where -e and pipefail are skipped or too eager. Know those cases, and still
# check the important commands yourself.
#
# Run: ./run 136

set -Eeuo pipefail
trap 'echo "${0##*/}: line $LINENO: \"$BASH_COMMAND\" failed with status $?" >&2' ERR

die() {
    printf '%s: %s\n' "${0##*/}" "$*" >&2
    exit 1
}

command -v awk >/dev/null || die "awk is needed"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# --- the script itself ----------------------------------------------------

name=${1:-world}                  # -u: optional arguments need a default
printf 'b 2\na 1\nc 3\n' >"$tmp/data"

total=$(awk '{ s += $2 } END { print s }' "$tmp/data")
echo "hello, $name: the total is $total"

# Expected "failures" must be allowed for, or the script stops:
matches=$(grep -c zzz "$tmp/data" || true)    # grep finds nothing: status 1
echo "lines with zzz: $matches"

count=0
for line in a b c; do
    count=$((count + 1))          # not ((count++)), which fails when count is 0
done
echo "counted $count"

# With set -e, a plain `return 1` or `false` at the end of a check stops
# the script. Call such functions in an if, or with ||.
is_even() { (( $1 % 2 == 0 )); }
if is_even 3; then echo "3 is even"; else echo "3 is odd"; fi

echo "done"

# IFS=$'\n\t'   # PITFALL: often added to strict mode, but it changes how every unquoted expansion and `read` splits: quote your variables instead

# TRY IT: add `false` before "done" and read the ERR report. Then add
# `echo "$undefined_name"` instead.
