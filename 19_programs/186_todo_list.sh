#!/usr/bin/env bash
# 186: Program: a todo list
#
# A small command-line tool with subcommands, like git: todo add, todo list,
# todo done 2. The tasks live in a plain text file, one per line, so you can
# also read and edit them by hand. Changes are written to a temporary file
# first, then moved into place, so a crash never leaves half a file behind.
#
# The list is kept in $TODO_FILE, or ~/.todo when that is not set, or the
# file given with -f. To try it without touching your home folder:
#   export TODO_FILE=/tmp/my-todo.txt
#   ./run 186 add buy milk
#   ./run 186 list
#
# `./run 186 demo` runs a whole session in a temporary folder.
#
# Run: ./run 186
# verify: args demo

set -euo pipefail

program=todo
todo_file=${TODO_FILE:-$HOME/.todo}
tmp_file=""   # set while a rewrite is in progress
demo_dir=""   # set while the demo runs

usage() {
    cat <<EOF
usage: $program [-f FILE] COMMAND [ARGUMENTS]

  add TEXT...   add a task
  list          show all tasks, with their numbers
  done N        mark task N as done
  remove N      delete task N
  clear         delete all tasks that are done
  demo          try every command on a temporary list

Tasks are kept in -f FILE, else \$TODO_FILE, else ~/.todo
EOF
}

die() {
    printf '%s: %s\n' "$program" "$1" >&2
    exit 2
}

# Runs when the script exits, for any reason (lesson 131).
cleanup() {
    if [[ -n $tmp_file ]]; then rm -f "$tmp_file"; fi
    if [[ -n $demo_dir ]]; then rm -rf "$demo_dir"; fi
}
trap cleanup EXIT

# task_count: prints how many tasks there are (0 when there is no file yet).
task_count() {
    if [[ -f $todo_file ]]; then
        awk 'END { print NR }' "$todo_file"
    else
        echo 0
    fi
}

# check_task <N>: stops with an error unless N is the number of a task.
check_task() {
    local n=$1
    [[ $n =~ ^[0-9]+$ ]] || die "'$n' is not a task number"
    ((n >= 1 && n <= $(task_count))) || die "there is no task $n"
}

# rewrite <awk arguments...>: runs awk over the list and replaces the list
# with its output. If awk fails, the list is left as it was.
rewrite() {
    tmp_file=$(mktemp "$todo_file.XXXXXX")
    awk "$@" "$todo_file" >"$tmp_file"
    mv "$tmp_file" "$todo_file"
    tmp_file=""
}

cmd_add() {
    (($# > 0)) || die "add: what is the task?"
    printf '[ ] %s\n' "$*" >>"$todo_file"
    echo "added task $(task_count): $*"
}

cmd_list() {
    if [[ ! -s $todo_file ]]; then   # -s: exists and is not empty
        echo "nothing to do"
        return
    fi
    awk '{ printf "%3d %s\n", NR, $0 }' "$todo_file"
}

cmd_done() {
    check_task "${1-}"
    rewrite -v n="$1" 'NR == n { sub(/^\[ \]/, "[x]") } { print }'
    echo "done: task $1"
}

cmd_remove() {
    check_task "${1-}"
    rewrite -v n="$1" 'NR != n'
    echo "removed task $1"
}

cmd_clear() {
    [[ -f $todo_file ]] || return 0
    local before after
    before=$(task_count)
    rewrite '!/^\[x\]/'
    after=$(task_count)
    echo "cleared $((before - after)) finished task(s)"
}

# demo: a whole session on a list in a temporary folder.
cmd_demo() {
    demo_dir=$(mktemp -d)
    todo_file=$demo_dir/todo.txt
    local step
    local -a steps=(
        "add buy milk"
        "add write the report"
        "add call Ada"
        "list"
        "done 2"
        "remove 1"
        "list"
        "clear"
        "list"
    )
    for step in "${steps[@]}"; do
        echo "\$ todo $step"
        # Unquoted on purpose: split the step into a command and its words.
        # shellcheck disable=SC2086
        run_command $step
        echo
    done
}

# run_command <command> [arguments...]: calls the matching cmd_ function.
run_command() {
    local command=$1
    shift
    case $command in
        add | list | done | remove | clear | demo) "cmd_$command" "$@" ;;
        help) usage ;;
        *) die "unknown command '$command' (try: $program help)" ;;
    esac
}

main() {
    local option
    while getopts ':f:h' option; do
        case $option in
            f) todo_file=$OPTARG ;;
            h) usage; exit 0 ;;
            :) die "-$OPTARG needs a file name" ;;
            *) die "unknown option -$OPTARG" ;;
        esac
    done
    shift $((OPTIND - 1))

    if (($# == 0)); then
        usage
        exit 0
    fi
    run_command "$@"
}

main "$@"

# TRY IT: add an `undo N` command that turns [x] back into [ ].
