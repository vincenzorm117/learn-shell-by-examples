#!/usr/bin/env bash
# 166: Checking syntax with bash -n
#
# `bash -n script` reads the whole script and reports syntax errors without
# running a single command. A missing `fi`, `done` or quote is found at once,
# instead of halfway through a run that already deleted files. It cannot
# find wrong logic, misspelled commands or bad variable names.
#
# Run: ./run 166

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

cat >"$dir/good.sh" <<'SCRIPT'
for f in *; do
    echo "$f"
done
SCRIPT

cat >"$dir/broken.sh" <<'SCRIPT'
echo "about to clean up"
if [[ -d /tmp ]]; then
    echo "found it"
SCRIPT

for script in good.sh broken.sh; do
    if errors=$("$BASH" -n "$dir/$script" 2>&1); then   # $BASH: this same bash
        echo "$script: syntax OK"
    else
        echo "$script: syntax error"
        echo "  ${errors##*/}"   # the message, without the folder in front
    fi
done
# good.sh: syntax OK
# broken.sh: syntax error
#   broken.sh: line 4: syntax error: unexpected end of file
#   (newer versions add: from `if' command on line 2)

# Not caught: this is valid syntax, it only fails when it runs.
echo 'ech "typo in the command name"' >"$dir/typo.sh"
"$BASH" -n "$dir/typo.sh" && echo "typo.sh: syntax OK (but would fail when run)"

# bash -n myscript.sh && ./myscript.sh   # a cheap check before every run

# TRY IT: remove a closing quote from good.sh and look at the message.
