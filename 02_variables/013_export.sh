#!/usr/bin/env bash
# 013: Environment variables and export
#
# Every program you start gets a copy of its parent's *environment*: a list
# of name=value pairs. A plain variable stays in this script. `export` adds it
# to the environment, so programs started from here see it too. They see a
# copy: a child can never change its parent's variables.
#
# Run: ./run 13

only_here="not exported"
export SHARED="exported"

# printenv NAME prints a variable from its own environment, so it shows what
# a child process sees.
printenv SHARED        # exported
printenv only_here     # prints nothing: the child never got it
echo "printenv finished with $?"   # 1: not found

# bash -c '...' starts a child bash that runs the code in quotes.
bash -c 'echo "child sees: [$SHARED] [$only_here]"'
bash -c 'SHARED=changed; echo "child changed it to: $SHARED"'
echo "parent still has: $SHARED"

# Many variables come from the environment you started in.
echo "HOME is $HOME"
printenv HOME

# TRY IT: export only_here at the end and run printenv only_here again.
