#!/usr/bin/env bash
# 068: Recursion
#
# A function may call itself. Each call gets its own arguments and its own
# locals, so recursion works, as long as every variable is local. It is slow
# in bash when each step needs $( ), so keep it for small or tree-shaped
# problems, like walking folders.
#
# Run: ./run 68

factorial() {
    local n=$1
    if ((n <= 1)); then
        echo 1
    else
        local rest
        rest=$(factorial $((n - 1)))
        echo $((n * rest))
    fi
}
echo "5! = $(factorial 5)"

# Recursion without $( ): print instead of returning.
countdown() {
    (($1 < 0)) && return
    echo "$1"
    countdown $(($1 - 1))
}
countdown 3

# Walk a folder tree.
dir=$(mktemp -d)
mkdir -p "$dir/a/b" "$dir/c"
touch "$dir/a/b/deep.txt" "$dir/top.txt"

walk() {
    local path=$1 indent=$2 entry
    for entry in "$path"/*; do
        [[ -e $entry ]] || continue           # an empty folder (lesson 050)
        echo "$indent${entry##*/}"            # ##*/ strips the folders in front
        [[ -d $entry ]] && walk "$entry" "$indent  "
    done
}
walk "$dir" ""
rm -rf "$dir"

# depth() { n=$1; ((n > 0)) && depth $((n - 1)); echo "back in $n"; }   # PITFALL: n is global: every call prints "back in 0"

# TRY IT: make factorial print every call: echo "factorial $n" >&2
