#!/usr/bin/env bash
# 172: Aliases and functions
#
# An alias replaces the first word of a command with some text, before the
# line is parsed. It cannot take arguments in the middle, and scripts do not
# expand aliases at all unless they turn on `shopt -s expand_aliases`. A
# function can do everything an alias can, and works the same in scripts and
# at the prompt. Use aliases only for short typing aids in ~/.bashrc.
#
# Run: ./run 172

alias greet='echo hello from the alias'
greet 2>/dev/null || echo "in a script, the alias is not used"

shopt -s expand_aliases   # takes effect from the next line on
alias greet='echo hello from the alias'
greet                      # hello from the alias
alias                      # lists every alias: alias greet='echo hello from the alias'
unalias greet

# The difference: a function gets arguments and can put them anywhere.
backup() { cp -- "$1" "$1.bak" && echo "saved $1.bak"; }
type -t backup             # function

# An alias only adds text at the front; the arguments come after it.
alias say='echo [said]'
say one two                # [said] one two
unalias say

# Typical lines for ~/.bashrc:
#   alias ll='ls -l'
#   alias grep='grep --color=auto'
#   mkcd() { mkdir -p -- "$1" && cd -- "$1"; }   # a function: an alias cannot do this
# To run the real command and skip an alias: \ls or command ls.

# alias greet='echo hi'; greet   # PITFALL: on one line this prints "command
#     # not found" even at the prompt: the line was parsed before the alias existed

# TRY IT: run `alias` in your terminal to see the aliases you already have.
