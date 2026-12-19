#!/usr/bin/env bash
# 104: Asking the user: read -p, -s, -t, -n
#
# read takes options for talking to a person. -p shows a prompt (only when
# input comes from a terminal), -s hides what is typed, -t gives up after a
# number of seconds, and -n N returns after N characters, without Enter.
# Always use -r, so that backslashes are kept as typed.
#
# Run: ./run 104
# verify: stdin Ada\nsecret\nfast\ny

read -rp "Your name: " name
echo "Hello, $name"

read -rsp "Password: " password
echo    # -s also hides the Enter key, so end the line ourselves
echo "your password has ${#password} characters"

if read -rt 5 -p "Quick, type something (5 seconds): " quick; then
    echo "you typed: $quick"
else
    echo "too slow"
fi

read -rn 1 -p "Continue? [y/n] " answer
echo
echo "you pressed: $answer"

# read name   # PITFALL: without -r, typing C:\temp gives C:temp: the backslash is eaten

# TRY IT: run the lesson with ./run 104 </dev/null. Every read fails at once.
