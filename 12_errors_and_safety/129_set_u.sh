#!/usr/bin/env bash
# 129: Unset variables are errors: set -u
#
# Normally an unset variable quietly expands to nothing, so a typo in a name
# goes unnoticed, and rm -rf "$buidl_dir"/* would empty the root folder. With
# `set -u` (nounset), using an unset variable is an error that stops the
# script. Where a variable may really be missing, give it a default with
# ${name:-default}, or test it with [[ -v name ]].
#
# Run: ./run 129

build_dir=/tmp/build
echo "a typo without set -u: [$buidl_dir]"     # [] and no complaint

# The failing cases run in a ( subshell ), so the lesson goes on.
( set -u; echo "with set -u: [$buidl_dir]"; echo "never printed" )
echo "the subshell stopped with status $?"   # 1, after "buidl_dir: unbound variable"

set -u

# Defaults keep set -u happy.
echo "editor: ${EDITOR_FOR_LESSON:-nano}"     # nano, if it is not set
echo "empty default: [${MAYBE_UNSET:-}]"      # [] without an error

# Checking first.
if [[ -v MAYBE_UNSET ]]; then
    echo "MAYBE_UNSET is set"
else
    echo "MAYBE_UNSET is not set"
fi

# Positional parameters count too: use ${1:-} when an argument is optional.
first=${1:-none}
echo "first argument: $first"

# "$@" and $# are always fine, even with no arguments (bash 4.4 and newer;
# bash 4.0-4.3 wrongly called an empty "${array[@]}" unbound).
echo "argument count: $#"
empty=()
echo "items: ${#empty[@]}"

# echo "$1"   # PITFALL: with set -u and no arguments: "$1: unbound variable", and the script stops

# TRY IT: run `./run 129 hello`, then remove the :-none from `first`.
