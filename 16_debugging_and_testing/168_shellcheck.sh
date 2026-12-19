#!/usr/bin/env bash
# 168: ShellCheck
#
# ShellCheck (https://www.shellcheck.net) reads a script and warns about the
# mistakes this course keeps calling pitfalls: missing quotes, `cd` that may
# fail, loops over `ls`. Install it with `brew install shellcheck` or
# `apt install shellcheck`. This lesson runs it if you have it.
#
# Run: ./run 168

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

cat >"$dir/messy.sh" <<'SCRIPT'
#!/usr/bin/env bash
target=$1
unused="never read"
cd $target
for f in $(ls *.txt); do
    cat $f
done
echo `date`
SCRIPT

if command -v shellcheck >/dev/null; then
    shellcheck --format=gcc "$dir/messy.sh" | sed "s|$dir/||"
else
    echo "shellcheck is not installed. It would say something like this:"
    cat <<'WARNINGS'
messy.sh:3:1: warning: unused appears unused. Verify use (or export if used externally). [SC2034]
messy.sh:4:1: warning: Use 'cd ... || exit' or 'cd ... || return' in case cd fails. [SC2164]
messy.sh:4:4: note: Double quote to prevent globbing and word splitting. [SC2086]
messy.sh:5:10: error: Iterating over ls output is fragile. Use globs. [SC2045]
messy.sh:6:9: note: Double quote to prevent globbing and word splitting. [SC2086]
messy.sh:8:6: note: Use $(...) notation instead of legacy backticks `...`. [SC2006]
WARNINGS
fi

# Each warning has a code. https://www.shellcheck.net/wiki/SC2086 explains it.
# When you have a good reason, silence one line with a comment just above it:
#   # shellcheck disable=SC2086
#   set -- $options    # splitting is wanted here
# Every lesson in this course passes shellcheck, apart from the deliberate
# mistakes in comments.

# TRY IT: run shellcheck on a lesson, or on your own scripts.
