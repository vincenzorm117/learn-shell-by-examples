#!/usr/bin/env bash
# 134: A die() helper
#
# Most scripts need the same three steps on a fatal error: print a message
# to stderr, starting with the script's name, then exit with a failure code.
# A tiny function, often called die, makes every check a one-liner:
#   [[ -f $file ]] || die "no such file: $file"
#
# This lesson fails on purpose: its last check calls die, with status 3.
#
# Run: ./run 134
# verify: fails

script=${0##*/}                     # the file name without its folder

# warn prints a message; die prints it and exits. An optional code goes first.
warn() {
    printf '%s: %s\n' "$script" "$*" >&2
}
die() {
    local code=1
    if [[ $1 =~ ^[0-9]+$ ]]; then
        code=$1
        shift
    fi
    warn "$@"
    exit "$code"
}

warn "this is only a warning"

# The checks read like a list of requirements.
dir=$(mktemp -d) || die "cannot make a temporary folder"
trap 'rm -rf "$dir"' EXIT
cd "$dir" || die "cannot enter $dir"
echo "all good so far"

# Inside $( ), exit only ends the subshell. Check the status yourself.
if ! value=$(die "inside \$( )"); then
    echo "die inside \$( ) only ended the subshell; the script goes on"
fi

config=settings.conf
[[ -f $config ]] || die 3 "no config file: $config"
echo "never printed"

# die() { echo "$*"; exit 1; }   # PITFALL: the message goes to stdout, so it vanishes into a pipe or an output file

# TRY IT: run `./run 134; echo "status: $?"`, then `./run 134 2>/dev/null`.
