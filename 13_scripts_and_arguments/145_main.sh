#!/usr/bin/env bash
# 145: The main "$@" pattern
#
# Larger scripts put their top-level code in a function called main, and
# call it on the last line with main "$@". Then every helper can be defined
# below or above it in any order, variables can be local, and a file cut off
# halfway by a download never runs half a script. The status of main becomes
# the script's exit status.
#
# Run: ./run 145 Ada Grace
# verify: args Ada Grace

main() {
    local names=("$@")
    ((${#names[@]} > 0)) || names=(world)

    local name
    for name in "${names[@]}"; do
        greet "$name"
    done
    summary "${#names[@]}"
}

# Helpers can come after main: they only need to exist when main runs.
greet() {
    printf 'Hello, %s!\n' "$1"
}

summary() {
    printf '(%d greeted)\n' "$1"
}

# Only run main when the file is run, not when it is sourced (for example by
# a test that wants to call greet on its own). When sourced, BASH_SOURCE[0]
# is this file but $0 is the caller. Strict mode goes here too, so that
# sourcing the file does not switch it on in the caller's shell.
if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
    set -euo pipefail
    main "$@"
fi

# main   # PITFALL: without "$@", main gets no arguments: the script always greets the world

# TRY IT: in an interactive bash, `source 13_scripts_and_arguments/145_main.sh`
# and then run `greet Linus`. main did not run.
