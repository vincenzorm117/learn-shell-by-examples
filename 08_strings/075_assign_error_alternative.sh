#!/usr/bin/env bash
# 075: Assign a default, fail, or use an alternative
#
# Three more forms. ${var:=default} is like :- but also stores the default in
# var. ${var:?message} stops the script with an error if var is unset or empty.
# ${var:+other} is the opposite of :-: it gives "other" only when var HAS a
# value. Each one also has a colon-less form that only reacts to "unset".
#
# Run: ./run 75

unset color
echo "${color:=blue}"      # blue
echo "color is $color"     # color is blue: the default stuck

# The : command does nothing, which makes it a neat way to set defaults.
: "${LESSON_LEVEL:=beginner}"
echo "level: $LESSON_LEVEL"

# :? stops the script. ( ) runs commands in a subshell, a copy of the shell,
# so here only the copy stops and the lesson goes on.
(
    unset file
    echo "using ${file:?no file given}"
    echo "never printed"
)
echo "the subshell stopped with status $?"   # 1, after an error on stderr

# :+ adds something only when a value is there.
verbose=yes
echo "flags: [${verbose:+--verbose}]"   # flags: [--verbose]
verbose=""
echo "flags: [${verbose:+--verbose}]"   # flags: []

# Without the colon, + asks "is it set at all?", even if empty.
echo "[${verbose+set}]"    # [set]
unset verbose
echo "[${verbose+set}]"    # []

# TRY IT: change :? to ? (no colon) and set file="" in the subshell. Does it
# still stop?
