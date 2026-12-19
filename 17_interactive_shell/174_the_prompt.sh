#!/usr/bin/env bash
# 174: The prompt, PS1
#
# The prompt is the variable PS1. Backslash escapes in it are replaced each
# time it is shown: \u user, \h host, \w folder (with ~ for home), \W the last
# part of the folder, \$ a $ (or # for root), \t the time. ${PS1@P} (bash
# 4.4+) expands a prompt string, so a script can show what it would look like.
#
# Run: ./run 174

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
mkdir -p "$dir/projects/web"
HOME=$dir   # only inside this script, so the ~ is predictable
cd "$dir/projects/web" || exit 1

show() { local PS1=$1; printf '%-22s -> [%s]\n' "$1" "${PS1@P}"; }

show '\w\$ '            # \w\$                  -> [~/projects/web$ ]
show '\W> '             # \W>                   -> [web> ]
show '\u@\h:\w\$ '      # your user name and host, then :~/projects/web$
show '[\t] \$ '         # the time now, such as [14:05:09] $
show 'jobs: \j \$ '     # jobs: 0 $   (the number of background jobs)

# Colors use terminal escape codes. Wrap them in \[ \] so bash knows they
# take no room on the screen; otherwise long lines wrap in the wrong place.
#   PS1='\[\e[32m\]\w\[\e[0m\]\$ '    green folder, then normal text
# PS2 is the prompt for a continued line (default "> "). PROMPT_COMMAND is a
# command run before each prompt is shown.
# To keep a prompt, set PS1 in ~/.bashrc (lesson 173).

# PS1="\w\$ "   # PITFALL: in double quotes \$ becomes a plain $ at once, so
#               # root no longer gets # in the prompt; use single quotes

# TRY IT: in your terminal, PS1='\W \$ ' and then cd around.
