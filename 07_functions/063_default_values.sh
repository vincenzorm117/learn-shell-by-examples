#!/usr/bin/env bash
# 063: Default argument values
#
# ${1:-default} is $1, or "default" if $1 is empty or missing. It works for
# any variable: ${name:-text}. ${name:=text} also stores the default in the
# variable. Without the colon, ${1-default} only replaces a missing value,
# not an empty one.
#
# Run: ./run 63

greet() {
    local name=${1:-world}
    local punct=${2:-!}
    echo "Hello, $name$punct"
}
greet
greet Ada
greet Ada "?"
greet ""            # empty counts as missing with :-

# With and without the colon.
show() {
    echo "  :- gives [${1:-default}]   - gives [${1-default}]"
}
echo "missing:"; show
echo "empty:";   show ""

# := assigns the default as well.
unset color
echo "color is ${color:=blue}"
echo "and it stays $color"

# ${1:=x}   # PITFALL: "$1: cannot assign in this way": := does not work on $1

# TRY IT: make greet's default name come from the variable USER.
