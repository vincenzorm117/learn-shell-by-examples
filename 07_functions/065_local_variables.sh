#!/usr/bin/env bash
# 065: Local variables
#
# Variables in bash are global by default, even when set inside a function.
# `local` makes one that only exists while the function runs. bash uses
# dynamic scope: a local is also seen by the functions that function calls,
# and it hides a global of the same name until the function returns.
#
# Run: ./run 65

count=1

leaky() {
    count=99            # changes the global
}
careful() {
    local count=42      # a new variable, gone when the function ends
    echo "inside careful: $count"
}

careful
echo "after careful: $count"
leaky
echo "after leaky: $count"

# Dynamic scope: show_level sees the caller's local.
level="global"
show_level() {
    echo "  show_level sees: $level"
}
outer() {
    local level="outer's local"
    show_level
}
outer
show_level

# local x=$(false); echo $?   # PITFALL: prints 0: the status is local's, not the command's

# TRY IT: in outer, after calling show_level, set level=changed. Which level is changed?
