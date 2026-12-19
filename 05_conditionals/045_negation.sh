#!/usr/bin/env bash
# 045: Negation with !
#
# `! command` flips the exit status: success becomes failure (1), and any
# failure becomes success (0). Inside [[ ]], ! negates a test. It needs a
# space after it.
#
# Run: ./run 45

if ! false; then
    echo "! false succeeds"
fi

! true
echo "! true gives status $?"

ls /no/such/folder 2>/dev/null
echo "ls fails with status $?"
! ls /no/such/folder 2>/dev/null
echo "! ls gives status $?"

# Negating a test.
dir=/no/such/folder
if [[ ! -d $dir ]]; then
    echo "$dir is not a folder"
fi

# Outside or inside the brackets: the same result.
name=""
! [[ -n $name ]] && echo "outside: the name is empty"
[[ ! -n $name ]] && echo "inside: the name is empty"

# if !false; then echo yes; fi   # PITFALL: "!false: command not found" (at the prompt: "event not found"); ! needs a space

# TRY IT: what does `! ! false` print for $? Guess, then check.
