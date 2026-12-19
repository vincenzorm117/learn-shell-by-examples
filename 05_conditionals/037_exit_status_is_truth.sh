#!/usr/bin/env bash
# 037: Exit status is truth
#
# `if` does not test a value, it runs a command. If the command finishes with
# status 0 (success), the `then` part runs. Any other status counts as false.
# So in the shell, 0 means true, the opposite of most languages.
#
# Run: ./run 37

if true; then
    echo "true succeeded, so this runs"
fi

if false; then
    echo "this never runs"
fi

# Any command works, not just true and false.
if ls / >/dev/null; then   # >/dev/null throws the listing away (lesson 099)
    echo "ls / succeeded"
fi

if ls /no/such/folder 2>/dev/null; then
    echo "this never runs either"
else
    echo "ls of a missing folder failed, with status $?"   # $? is still ls's status here
fi

# if 0; then echo yes; fi   # PITFALL: "0: command not found"; if runs commands, it does not read numbers

# TRY IT: replace `ls /` with `grep -q root /etc/passwd`. grep succeeds when it
# finds a match.
