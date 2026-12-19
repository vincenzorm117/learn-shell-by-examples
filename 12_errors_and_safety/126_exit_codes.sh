#!/usr/bin/env bash
# 126: Exit code conventions
#
# Exit codes are the shell's error values. 0 is success and 1 a general
# failure. By custom, 2 means "you called me wrongly" (a usage error). The
# shell itself uses 126 for "found but cannot run", 127 for "command not
# found", and 128+N for "killed by signal N". Pick your own codes from 1 to
# 125, and say what they mean in your script's help.
#
# Run: ./run 126

dir=$(mktemp -d)

ls /no/such/folder 2>/dev/null
echo "ls of a missing folder: $?"          # 1 on macOS, 2 on Linux: tools differ

grep pattern /no/such/file 2>/dev/null
echo "grep, file missing: $?"              # 2: grep's "error" code (1 means no match)

printf 'echo hi\n' >"$dir/script.sh"       # no execute permission
"$dir/script.sh" 2>/dev/null
echo "not executable: $?"                  # 126

no_such_command_here 2>/dev/null
echo "not found: $?"                       # 127

# A process killed by a signal ends with 128 + the signal number.
# TERM is signal 15, so 143. (kill -l 15 prints the name.) The { } 2>/dev/null
# hides bash's "Terminated" message.
{ bash -c 'kill -TERM $$'; } 2>/dev/null
echo "killed by TERM: $? ($(kill -l 15))"  # 143 (TERM)

# Codes only go up to 255: exit 256 wraps around to 0, which means success.
bash -c 'exit 256'
echo "exit 256 gives: $?"                  # 0

# A failure in a subshell or function is reported with its own code.
(exit 3)
echo "subshell: $?"                        # 3

rm -rf "$dir"

# exit -1   # PITFALL: becomes 255, not -1: codes are 0-255 only

# TRY IT: press Ctrl-C while `sleep 10` runs, then echo $?. INT is signal 2.
