# Worked answers for quiz 17: The interactive shell
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Print what kind of command the name $1 is: alias, keyword, function,
# builtin or file. Print "not found" if it is none of these. (Lesson 171)
kind_of() {
    local kind
    kind=$(type -t -- "$1")
    echo "${kind:-not found}"
}

# 2. Succeed if a program or command named $1 can be run, fail if not. Print
# nothing. (Lesson 171)
have() {
    command -v -- "$1" >/dev/null
}

# 3. Search the folders in $PATH yourself, in order, without type, which or
# command -v. Print the full path of the first executable file named $1, or
# return 1 if there is none. (Lesson 171)
find_in_path() {
    local folder
    local IFS=:
    for folder in $PATH; do
        if [[ -f $folder/$1 && -x $folder/$1 ]]; then
            echo "$folder/$1"
            return 0
        fi
    done
    return 1
}

# 4. Add the folder $1 to the front of PATH, unless it is already one of the
# folders in PATH. Then the PATH stays as it was. (Lesson 171)
path_prepend() {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH=$1:$PATH ;;
    esac
}

# 5. Succeed if $1 is the name of an alias, fail if not. (Lesson 172)
is_alias() {
    alias -- "$1" >/dev/null 2>&1
}

# 6. Print "interactive" if the shell running this is interactive, and
# "script" if not. (Lesson 173)
shell_mode() {
    if [[ $- == *i* ]]; then
        echo interactive
    else
        echo script
    fi
}

# 7. Print what the prompt string $1 would look like, with its escapes
# expanded. In a folder named "my proj", 'in \W> ' prints "in my proj> ".
# (Lesson 174)
show_prompt() {
    echo "${1@P}"
}

# 8. Print, one per line, the words in "${@:2}" that start with $1, in the
# given order. complete_from st start stop restart prints start and stop.
# (Lesson 176)
complete_from() {
    compgen -W "${*:2}" -- "$1"
}

# 9. A completion function for a command `todo` that has the subcommands add,
# done and list. When the word being completed is the first argument,
# set COMPREPLY to the subcommands that start with it. For the second
# argument of `done`, offer the numbers 1, 2 and 3 that match. Otherwise
# set COMPREPLY to an empty array. (Lesson 176)
_todo_complete() {
    local word=${COMP_WORDS[COMP_CWORD]}
    COMPREPLY=()
    if ((COMP_CWORD == 1)); then
        mapfile -t COMPREPLY < <(compgen -W "add done list" -- "$word")
    elif ((COMP_CWORD == 2)) && [[ ${COMP_WORDS[1]} == done ]]; then
        mapfile -t COMPREPLY < <(compgen -W "1 2 3" -- "$word")
    fi
}
