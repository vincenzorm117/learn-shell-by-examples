#!/usr/bin/env bash
# 015: Variables bash sets for you
#
# Bash keeps some variables up to date by itself. They are handy for temporary
# file names, timing, random choices and messages. Your output will differ from
# the comments, since most of these change from run to run.
#
# Run: ./run 15

echo "process id of this script: $$"
echo "process id of its parent:  $PPID"
echo "a random number, 0-32767:  $RANDOM"
echo "another one:               $RANDOM"
echo "current folder:            $PWD"
echo "home folder:               $HOME"
echo "this is line number:       $LINENO"
echo "bash version:              $BASH_VERSION"

sleep 1   # wait one second
echo "seconds since the start:   $SECONDS"   # 1 (or 2)

# Seen already: $0 is the script's name (lesson 002), $? the last status (lesson 008).

# TRY IT: set SECONDS=0 before the sleep. Assigning to it restarts the count.
