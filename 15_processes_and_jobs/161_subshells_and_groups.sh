#!/usr/bin/env bash
# 161: Subshells ( ) and groups { }
#
# Both run several commands as one, for example to send all their output to
# one place. ( ) runs them in a subshell, a copy of the shell: cd, variables
# and shopt changes inside it vanish when it ends. { } runs them in the
# current shell, so changes stay. { } needs spaces inside and a ; or newline
# before the }.
#
# Run: ./run 161

count=1
(count=2; cd /; echo "in ( ): count=$count, folder=$PWD")
echo "after ( ): count=$count"     # after ( ): count=1

{ count=3; echo "in { }: count=$count"; }
echo "after { }: count=$count"     # after { }: count=3

# Both can be redirected as a whole.
{ echo "banana"; echo "apple"; } | sort   # apple, then banana

# A subshell is the tidy way to work in another folder for a moment.
(cd /tmp && echo "working in $PWD")
echo "back in $PWD"                # the folder you ran the lesson from

# A command substitution $( ), a pipeline part and a & job are subshells too.
x=1
echo "$(x=5; echo "inside: $x")"   # inside: 5
echo "outside: $x"                 # outside: 1

# $$ stays the same in a subshell; $BASHPID is the real pid of this copy.
echo "same \$\$: $( [[ $$ == "$(echo $$)" ]] && echo yes )"   # same $$: yes
( [[ $BASHPID != "$$" ]] && echo "but a different BASHPID" )

# Exit in a subshell only leaves the subshell.
(exit 4)
echo "subshell status: $?"         # subshell status: 4

# check || (echo "failed"; exit 1)   # PITFALL: exit only leaves the ( ), and
#                                    # the script carries on; use { ...; }

# TRY IT: write {echo hi} without spaces and read the error.
