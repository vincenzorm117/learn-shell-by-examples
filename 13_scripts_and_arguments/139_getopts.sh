#!/usr/bin/env bash
# 139: Short options with getopts
#
# getopts is bash's built-in parser for short options like -v and -q. You
# give it the letters you accept, and call it in a loop: each call puts the
# next option letter in a variable. It understands -vq as -v -q, and stops at
# the first argument that is not an option, or at --. Afterwards,
# `shift $((OPTIND - 1))` removes the options, leaving the other arguments.
#
# Run: ./run 139 -v -n file1 file2
# verify: args -vn file1 file2

verbose=no
dry_run=no
while getopts "vn" opt; do
    case $opt in
        v) verbose=yes ;;
        n) dry_run=yes ;;
        *) exit 2 ;;          # an unknown option: getopts printed an error
    esac
done
shift $((OPTIND - 1))         # OPTIND is the index of the next argument

echo "verbose=$verbose dry_run=$dry_run"
echo "other arguments: $# ($*)"

# Options must come first: getopts stops at the first plain argument.
# So in `-v file1 -n`, the -n is an ordinary argument.

# Inside a function, reset OPTIND first: getopts keeps its place in it.
count_flags() {
    local OPTIND opt count=0
    while getopts "abc" opt; do
        count=$((count + 1))
    done
    echo "flags: $count"
}
count_flags -a -bc file    # flags: 3
count_flags -c             # flags: 1, which works again because OPTIND is local

# while getopts "vn" opt; do ...; done; echo "$1"   # PITFALL: without the shift, $1 is still the first option, not the first file

# TRY IT: run `./run 139 -x`, then `./run 139 file -v`.
