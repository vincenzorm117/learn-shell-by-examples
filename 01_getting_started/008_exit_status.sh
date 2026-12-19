#!/usr/bin/env bash
# 008: Exit status
#
# Every command finishes with an exit status, a number from 0 to 255. 0 means
# success, anything else means failure. $? holds the status of the last
# command. A script's own status is set with `exit N`, or is that of the last
# command it ran.
#
# Run: ./run 8

true
echo "true finished with $?"

false
echo "false finished with $?"

ls /no/such/folder 2>/dev/null   # 2>/dev/null hides the error message (lesson 099)
echo "ls of a missing folder finished with $?"

# $? changes after every command, even echo.
false
echo "first read: $?"
echo "second read: $?"

exit 0   # try changing this to 3, then: ./run 8; echo $?
