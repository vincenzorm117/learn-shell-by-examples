#!/usr/bin/env bash
# 175: History
#
# An interactive shell keeps a list of the lines you typed, saved in
# ~/.bash_history. Up arrow and Ctrl-R (search) use it, `history` lists it,
# and history expansion reuses it: !! is the last command, !$ its last word.
# Scripts have history turned off, but `set -o history` turns it on, which
# lets this lesson show it.
#
# Run: ./run 175

# Once history is on, every line read is recorded, comments included, so
# the explanations for this part come first. `history` lists the lines so
# far, numbered:
#     1  echo one two
#     2  echo three
#     3  history
# and fc -l lists a range: from 3 lines back to 2 lines back.
HISTFILE=   # do not save to a file
set -o history
echo one two
echo three
history
fc -ln -3 -2

set -H      # turn on history expansion (on by default at the prompt)
echo "the last word was" !$
echo again: !!
# bash prints each expanded line before it runs it:
#   echo "the last word was" -H
#   the last word was -H
#   echo again: echo "the last word was" -H
#   again: echo the last word was -H
set +H

# Typed at the prompt, the most useful ones are:
#   !!           the whole last command:  sudo !!
#   !$           its last argument:       mkdir long/path && cd !$
#   !ls          the last command that started with ls
#   ^old^new     the last command, with old replaced by new
#   fc           open the last command in $EDITOR, and run it when you save
#   Ctrl-R       search back through history as you type
# Settings for ~/.bashrc:
#   HISTSIZE=10000 HISTFILESIZE=20000   keep more
#   HISTCONTROL=ignoreboth              skip duplicates and lines starting with a space
#   shopt -s histappend                 add to the file instead of overwriting it

# echo "Hello!"   # PITFALL at the prompt: ! in double quotes starts history
#                 # expansion: "event not found". Use single quotes: 'Hello!'

# TRY IT: at your prompt, type `echo a b c`, then `echo !$` and `echo !*`.
