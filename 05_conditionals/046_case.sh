#!/usr/bin/env bash
# 046: case
#
# case compares one value against a list of patterns and runs the first
# branch that matches. Each branch ends with ;; and the whole thing with esac.
# It is clearer than a chain of elifs that test the same variable.
#
# Run: ./run 46
# verify: args start

command=${1:-help}   # $1, or "help" if no argument was given (lesson 063)

case $command in
    start)
        echo "starting"
        ;;
    stop)
        echo "stopping"
        ;;
    help)
        echo "usage: ./run 46 start|stop"
        ;;
    *)
        echo "unknown command: $command"
        ;;
esac

# The last pattern, *, matches anything: it is the "else".
fruit="pear"
case $fruit in
    apple) echo "an apple" ;;
    pear) echo "a pear" ;;
    *) echo "something else" ;;
esac

# TRY IT: ./run 46 stop, ./run 46 launch and plain ./run 46.
