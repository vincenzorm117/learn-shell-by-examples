#!/usr/bin/env bash
# 176: Programmable completion
#
# When you press Tab, bash asks a completion spec what to offer. `complete -W
# "words" cmd` offers a fixed list for cmd. `complete -F func cmd` calls func,
# which reads the line from COMP_WORDS and COMP_CWORD and puts the choices in
# the array COMPREPLY. `compgen` prints what a spec would offer, so you can
# test it from a script.
#
# Run: ./run 176

compgen -W "start stop status restart" -- st   # start, stop, status (one per line)

complete -W "start stop status restart" deploy
complete -p deploy   # complete -W 'start stop status restart' deploy

# A function: complete subcommands first, then files for "open".
_notes() {
    local word=${COMP_WORDS[COMP_CWORD]}
    if ((COMP_CWORD == 1)); then
        mapfile -t COMPREPLY < <(compgen -W "list open delete" -- "$word")
    elif [[ ${COMP_WORDS[1]} == open ]]; then
        mapfile -t COMPREPLY < <(compgen -f -- "$word")
    fi
}
complete -F _notes notes

# Pretend the user typed "notes de" and pressed Tab:
COMP_WORDS=(notes de) COMP_CWORD=1
_notes
echo "${COMPREPLY[@]}"   # delete

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1
touch todo.txt today.md other.txt
COMP_WORDS=(notes open tod) COMP_CWORD=2
_notes
printf '%s\n' "${COMPREPLY[@]}" | sort   # today.md, todo.txt

# Put complete lines in ~/.bashrc. Most tools ship completions; install the
# bash-completion package to load them (brew install bash-completion@2).

# COMPREPLY=($(compgen -W "$words" -- "$word"))   # PITFALL: splits choices
#     # that contain spaces; mapfile -t keeps one choice per line

# TRY IT: source this file in your terminal (. 17_interactive_shell/176_completion.sh),
# then type `deploy st` and press Tab twice.
