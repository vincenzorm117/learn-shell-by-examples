#!/usr/bin/env bash
# 014: A variable for one command
#
# NAME=value before a command puts NAME in that command's environment only.
# Nothing in the script changes. It is the usual way to tweak how a single
# program behaves, such as its time zone (TZ) or language (LC_ALL).
#
# Run: ./run 14

GREETING=hi printenv GREETING    # hi
echo "afterwards: [$GREETING]"   # []: only printenv had it

TZ=UTC date +%Z                  # UTC, whatever your own time zone is
A=1 B=2 bash -c 'echo "$A $B"'   # 1 2: several at once (bash -c: lesson 013)

# GREETING=hi echo "$GREETING"   # PITFALL: prints an empty line: $GREETING is
#                                #   expanded by this shell before echo starts

# This is also why `greeting=Hello there` fails: it runs the command `there`
# with greeting=Hello in its environment.

# TRY IT: run `LC_ALL=C date` and `date` and compare. LC_ALL sets the
# language, for this one command.
