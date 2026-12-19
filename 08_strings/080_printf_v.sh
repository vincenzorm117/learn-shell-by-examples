#!/usr/bin/env bash
# 080: printf -v: format into a variable
#
# printf -v name FORMAT ARGS... stores the result in a variable instead of
# printing it. It is faster than var=$(printf ...) because no subshell starts,
# and it keeps trailing newlines, which $( ) removes.
#
# Run: ./run 80

printf -v padded "%05d" 42
echo "$padded"            # 00042

printf -v row "%-6s|%4d" ada 97
echo "[$row]"             # [ada   |  97]

printf -v with_newline "a\n"
echo "${#with_newline}"   # 2: the newline was kept
from_subshell=$(printf "a\n")
echo "${#from_subshell}"  # 1: $( ) dropped it

# The variable's name can itself come from a variable, so a function can
# fill in a variable that its caller names.
to_upper() {
    printf -v "$1" '%s' "${2^^}"
}
to_upper result "hello"
echo "$result"            # HELLO

# printf -v "%05d" 42   # PITFALL: error "`%05d': not a valid identifier": the name must come right after -v

# TRY IT: printf -v now '%(%H:%M)T' -1 stores the current time (bash 4.2+).
