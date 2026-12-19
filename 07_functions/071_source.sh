#!/usr/bin/env bash
# 071: Loading functions with source
#
# `source file` (or `. file`) runs a file in the current shell, so the
# functions and variables it defines stay available. That is how you share
# functions between scripts. Find the file relative to the script itself,
# not to the folder you happen to be in.
#
# Run: ./run 71

here=$(dirname "${BASH_SOURCE[0]}")   # the folder this script is in
source "$here/lib_greet.sh"

greet
greet Ada
farewell Ada
echo "the library set GREETING to $GREETING"

# A library can be loaded more than once; later definitions replace earlier ones.
greet() { echo "Hi, $1 (redefined)"; }
greet Bob

# source lib_greet.sh   # PITFALL: "No such file or directory" unless you happen to be in 07_functions
# bash lib_greet.sh     # PITFALL: runs in a new shell: the functions are gone when it ends

# TRY IT: set GREETING=Howdy before the source line.
