#!/usr/bin/env bash
# Runs one quiz. Started by ./quiz, not meant to be run by hand:
#   quiz_harness.sh <quiz folder> <solution file> [challenge number]
#
# Each challenge's test runs in its own subshell, inside a fresh empty folder,
# with stdin from /dev/null and a time limit. The solution file (quiz.sh, or
# quiz_answers.sh) is sourced first, then quiz_tests.sh, then the test runs.
#
# Writing tests (quiz_tests.sh): one function per challenge, named
# test_cNN_name, made of the check_* calls below. Call checks directly, not
# inside $( ) or a pipeline, so that a failed check can stop the test.

quiz_dir=$1
solution=$2
only=$3
tests_file=$quiz_dir/quiz_tests.sh
time_limit=${QUIZ_TIME_LIMIT:-5}

# --- Helpers for quiz files and tests --------------------------------------

# The body of an unsolved challenge. Leaves a mark so the challenge is listed
# as `todo` rather than FAILED.
todo() {
    echo "not yet implemented" >&2
    : >"$QUIZ_TODO_MARK"
    return 99
}

# Stops the test as todo if the challenge called `todo`.
_quiz_todo_guard() {
    [[ -e $QUIZ_TODO_MARK ]] && exit 99
    return 0
}

# Prints a labelled value: on one line if it fits, else as a block.
_quiz_show() {
    local label=$1 value=$2
    if [[ $value == *$'\n'* ]]; then
        printf '%s\n' "$label"
        printf '%s\n' "$value" | sed 's/^/            | /'
    else
        printf '%-11s "%s"\n' "$label" "$value"
    fi
}

# _quiz_fail <what was run> [label value]...
_quiz_fail() {
    _quiz_todo_guard
    printf '%-11s %s\n' "ran:" "$1"
    shift
    while (($# >= 2)); do
        _quiz_show "$1" "$2"
        shift 2
    done
    if [[ -s $QUIZ_STDERR ]]; then
        _quiz_show "stderr:" "$(<"$QUIZ_STDERR")"
    fi
    exit 1
}

# check_output <expected stdout> <command> [args...]
# Trailing newlines are ignored, the same as with $( ).
check_output() {
    local expected=$1 actual
    shift
    actual=$("$@" 2>"$QUIZ_STDERR")
    _quiz_todo_guard
    [[ $actual == "$expected" ]] ||
        _quiz_fail "$*" "expected:" "$expected" "got:" "$actual"
}

# check_stderr <expected stderr> <command> [args...]
check_stderr() {
    local expected=$1 actual
    shift
    "$@" >/dev/null 2>"$QUIZ_STDERR"
    _quiz_todo_guard
    actual=$(<"$QUIZ_STDERR")
    : >"$QUIZ_STDERR"
    [[ $actual == "$expected" ]] ||
        _quiz_fail "$*" "expected on stderr:" "$expected" "got on stderr:" "$actual"
}

# check_status <expected exit status> <command> [args...]
check_status() {
    local expected=$1 actual
    shift
    "$@" >/dev/null 2>"$QUIZ_STDERR"
    actual=$?
    _quiz_todo_guard
    [[ $actual == "$expected" ]] ||
        _quiz_fail "$*" "expected status:" "$expected" "got status:" "$actual"
}

# check_ok <command> [args...]: the command must succeed (status 0).
check_ok() {
    "$@" >/dev/null 2>"$QUIZ_STDERR"
    local actual=$?
    _quiz_todo_guard
    ((actual == 0)) || _quiz_fail "$*" "expected:" "success (status 0)" "got status:" "$actual"
}

# check_fails <command> [args...]: the command must fail (any status but 0).
check_fails() {
    "$@" >/dev/null 2>"$QUIZ_STDERR"
    local actual=$?
    _quiz_todo_guard
    ((actual != 0)) || _quiz_fail "$*" "expected:" "failure (status not 0)" "got status:" "0"
}

# check_eq <expected> <actual> [description]: compare two values you computed.
check_eq() {
    _quiz_todo_guard
    [[ $2 == "$1" ]] || _quiz_fail "${3:-a comparison}" "expected:" "$1" "got:" "$2"
}

# check_var <variable name> <expected value>: after calling a function in the
# test itself (not in $( )), check a variable it was meant to set.
check_var() {
    _quiz_todo_guard
    if [[ ! -v $1 ]]; then
        _quiz_fail "the variable $1" "expected:" "$2" "got:" "(not set)"
    fi
    [[ ${!1} == "$2" ]] || _quiz_fail "the variable $1" "expected:" "$2" "got:" "${!1}"
}

# check_file <path> <expected contents>: trailing newlines are ignored.
check_file() {
    _quiz_todo_guard
    [[ -f $1 ]] || _quiz_fail "the file $1" "expected:" "$2" "got:" "(no such file)"
    local actual
    actual=$(<"$1")
    [[ $actual == "$2" ]] || _quiz_fail "the file $1" "expected:" "$2" "got:" "$actual"
}

# check_no_file <path>: the path must not exist.
check_no_file() {
    _quiz_todo_guard
    [[ ! -e $1 && ! -L $1 ]] || _quiz_fail "the path $1" "expected:" "(nothing there)" "got:" "it exists"
}

# zcall <function> [args...]: for zsh quizzes. Runs a function from the zsh
# solution file in a fresh zsh. Use it as the command of any check:
#   check_output "3" zcall count_args a b c
zcall() {
    zsh -f -c '
        todo() { print -u2 "not yet implemented"; : >| "$QUIZ_TODO_MARK"; return 99 }
        source "$QUIZ_SOLUTION" || exit 1
        "$@"' zsh "$@"
}

# --- The runner -------------------------------------------------------------

mapfile -t tests < <(grep -oE '^test_c[0-9]{2}_[A-Za-z0-9_]+' "$tests_file")
if [[ -n $only ]]; then
    mapfile -t tests < <(printf '%s\n' "${tests[@]}" | grep "^test_c${only}_")
    if ((${#tests[@]} == 0)); then
        echo "quiz $(basename "$quiz_dir") has no challenge $only" >&2
        exit 2
    fi
fi

if [[ $solution == *.zsh ]]; then
    syntax_errors=$(zsh -n "$solution" 2>&1)
else
    syntax_errors=$("$BASH" -O extglob -n "$solution" 2>&1)
fi
if [[ -n $syntax_errors ]]; then
    echo "$(basename "$solution") has a syntax error, so no challenge can run yet:" >&2
    printf '%s\n' "$syntax_errors" | sed "s|$quiz_dir/||; s/^/    /" >&2
    exit 1
fi

work=$(mktemp -d "${TMPDIR:-/tmp}/quiz.XXXXXX") || exit 1
trap 'rm -rf "$work"' EXIT

# run_test <test function>: leaves its output in $work/<name>/out and prints
# one of: ok, todo, failed, timeout.
run_test() {
    local name=$1 dir=$work/$1 pid watchdog status
    mkdir -p "$dir/cwd"
    (
        export QUIZ_TODO_MARK=$dir/todo QUIZ_STDERR=$dir/stderr
        export QUIZ_SOLUTION=$solution QUIZ_DIR=$quiz_dir
        : >"$QUIZ_STDERR"
        cd "$dir/cwd" || exit 1
        if [[ $solution != *.zsh ]]; then
            # shellcheck disable=SC1090
            source "$solution" 2>"$QUIZ_STDERR" || true
        fi
        # shellcheck disable=SC1090
        source "$tests_file"
        "$name"
    ) </dev/null >"$dir/out" 2>&1 &
    pid=$!
    # The watchdog must not hold our stdout open: we run inside $( ).
    (sleep "$time_limit" && kill -KILL "$pid" 2>/dev/null && : >"$dir/timeout") >/dev/null 2>&1 &
    watchdog=$!
    wait "$pid"
    status=$?
    kill "$watchdog" 2>/dev/null
    wait "$watchdog" 2>/dev/null

    if [[ -e $dir/timeout ]]; then
        echo timeout
    elif [[ -e $dir/todo ]]; then
        echo todo
    elif ((status == 0)); then
        echo ok
    else
        if [[ ! -s $dir/out ]]; then
            printf 'the test stopped with status %s (did your code call exit?)\n' "$status" >"$dir/out"
            [[ -s $dir/stderr ]] && _quiz_show "stderr:" "$(<"$dir/stderr")" >>"$dir/out"
        fi
        echo failed
    fi
}

solved=0
for test in "${tests[@]}"; do
    label=${test#test_}
    result=$(run_test "$test")
    case $result in
        ok)
            ((solved++))
            printf '  ok      %s\n' "$label"
            ;;
        todo)
            printf '  todo    %s\n' "$label"
            ;;
        timeout)
            printf '  FAILED  %s\n' "$label"
            printf '        took longer than %s seconds: an endless loop, or waiting for input?\n' "$time_limit"
            ;;
        *)
            printf '  FAILED  %s\n' "$label"
            sed 's/^/        /' "$work/$test/out"
            ;;
    esac
    # A single challenge gets full details, even when it passes or is todo.
    if [[ -n $only && $result != failed && -s $work/$test/out ]]; then
        sed 's/^/        /' "$work/$test/out"
    fi
done

printf '\n%d of %d solved\n' "$solved" "${#tests[@]}"
((solved == ${#tests[@]}))
