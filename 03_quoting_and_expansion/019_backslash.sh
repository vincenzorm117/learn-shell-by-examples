#!/usr/bin/env bash
# 019: The backslash
#
# Outside quotes, a backslash makes the next character an ordinary one: \$ is a
# dollar sign, "\ " is a space that does not split words. A backslash at the
# very end of a line joins the next line to this one, which is how long
# commands are split up.
#
# Run: ./run 19

echo a\ \ \ b         # a   b    : three escaped spaces
echo \$HOME           # $HOME
echo \"quoted\"       # "quoted"
echo \\               # \

# A backslash is not a way to write a tab or a newline: \t is just t here...
echo one\ttwo         # onettwo
# ...and inside double quotes it stays a backslash and a t.
echo "one\ttwo"       # one\ttwo  (lesson 020 shows how to get a real tab)

# Line continuation: these three lines are one echo command.
echo this is \
    a single \
    command

# A space after the final \ is invisible, but it breaks the continuation: the
# \ escapes the space instead of the line end, and the next line runs as a
# command of its own ("command not found").

# TRY IT: create a file called "my file.txt" with touch, using backslashes
# and no quotes, then remove it the same way.
