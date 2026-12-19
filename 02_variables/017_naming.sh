#!/usr/bin/env bash
# 017: Naming variables
#
# Names are case-sensitive. By convention, UPPERCASE names belong to the
# environment and to bash itself (HOME, PATH, PWD, LANG), and to your exported
# settings and constants. Name your own variables in lowercase, so that you can
# never overwrite one of those by accident.
#
# Run: ./run 17

name="lowercase"
NAME="uppercase"
echo "$name $NAME"     # two different variables

# PATH is the list of folders searched for commands, so a variable you call
# "path" must not be spelled PATH.
path="/tmp/report.txt"
echo "my path: $path"
echo "the command search path: $PATH"

# PATH="/tmp/report.txt"   # PITFALL: every later command, such as ls, fails
#                          #   with "command not found"
# USER="ada"               # PITFALL: no error, but other code that reads $USER
#                          #   now gets the wrong name

# TRY IT: run `env` or `printenv` to list the environment, and notice that
# every name is uppercase.
