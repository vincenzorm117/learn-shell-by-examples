#!/usr/bin/env bash
# 190: Program: a tiny test runner
#
# Tests for shell functions, in the style of the quizzes: a test is a function
# whose name starts with test_, and it fails if an assertion fails. The runner
# finds the test functions with declare -F, runs each one in a subshell in an
# empty temporary folder (so tests cannot disturb each other), and reports.
# Its exit status is the number of failed tests, so 0 means all passed.
#
# Try: ./run 190 -v
#      ./run 190 -k leap        (only tests whose name contains "leap")
#      ./run 190 my_tests.sh    (a file of your own test_ functions)
#
# Run: ./run 190

set -euo pipefail

program=testrun
work=""

usage() {
    cat <<EOF
usage: $program [-v] [-k TEXT] [FILE...]

Sources each FILE, then runs every function whose name starts with test_.
With no FILE, runs the example tests built into this script.

  -v        verbose: also show the output of tests that pass
  -k TEXT   only run tests whose name contains TEXT
  -h        show this help

In a test, use: assert_eq EXPECTED ACTUAL, assert_ok CMD..., assert_fails CMD...
EOF
}

die() {
    printf '%s: %s\n' "$program" "$1" >&2
    exit 2
}

cleanup() {
    if [[ -n $work ]]; then rm -rf "$work"; fi
}
trap cleanup EXIT

# --- Assertions, for the tests to use --------------------------------------
# Each one ends the test with `exit 1` when it fails. Tests run in a subshell,
# so exit leaves only that subshell. (We cannot rely on set -e there: bash
# ignores it inside a function called as part of an `if` or `||`.)

assert_eq() {
    if [[ $1 != "$2" ]]; then
        printf "expected '%s', got '%s'%s\n" "$1" "$2" "${3:+ ($3)}" >&2
        exit 1
    fi
}

assert_ok() {
    "$@" || { echo "expected success: $*" >&2; exit 1; }
}

assert_fails() {
    if "$@"; then
        echo "expected failure: $*" >&2
        exit 1
    fi
}

# --- The examples: two functions, and their tests ---------------------------

load_examples() {
    # slugify <text>: lower case, runs of other characters become one -.
    slugify() {
        local text=${1,,}
        text=$(printf '%s' "$text" | tr -cs 'a-z0-9' '-')
        text=${text#-}
        echo "${text%-}"
    }

    # is_leap_year <year>
    is_leap_year() {
        local y=$1
        ((y % 4 == 0 && (y % 100 != 0 || y % 400 == 0)))
    }

    test_slugify_simple() { assert_eq "hello-world" "$(slugify "Hello World")"; }
    test_slugify_punctuation() { assert_eq "what-s-new" "$(slugify "What's new?!")"; }
    test_slugify_empty() { assert_eq "" "$(slugify "")"; }
    test_leap_years() {
        assert_ok is_leap_year 2024
        assert_ok is_leap_year 2000
    }
    test_not_leap_years() {
        assert_fails is_leap_year 2023
        assert_fails is_leap_year 1900
    }
    test_runs_in_empty_folder() {
        assert_eq "" "$(ls)" "the folder should be empty"
        echo "data" >file.txt   # safe: the folder is thrown away afterwards
        assert_eq "data" "$(<file.txt)"
    }
}

# --- The runner --------------------------------------------------------------

# run_tests <verbose> <filter>: runs the tests, prints a report, and returns
# the number of failures.
run_tests() {
    local verbose=$1 filter=$2 test output status
    local passed=0 failed=0
    local -a tests

    # declare -F prints "declare -f name" for every function, sorted by name.
    mapfile -t tests < <(declare -F | awk '$3 ~ /^test_/ { print $3 }')
    ((${#tests[@]} > 0)) || die "no test_ functions found"

    for test in "${tests[@]}"; do
        [[ $test == *"$filter"* ]] || continue
        mkdir "$work/$test"
        # $( ) runs the test in a subshell: its cd, its variables and its
        # exit stay there, and we get its output and its status.
        if output=$(cd "$work/$test" && "$test" 2>&1 </dev/null); then
            status=ok
            ((passed += 1))
        else
            status=FAILED
            ((failed += 1))
        fi
        printf '%-6s %s\n' "$status" "$test"
        if [[ -n $output ]] && { [[ $status == FAILED ]] || $verbose; }; then
            printf '%s\n' "$output" | sed 's/^/         | /'
        fi
    done

    echo
    echo "$passed passed, $failed failed"
    return $((failed > 255 ? 255 : failed))
}

main() {
    local verbose=false filter="" option file
    while getopts ':vk:h' option; do
        case $option in
            v) verbose=true ;;
            k) filter=$OPTARG ;;
            h) usage; exit 0 ;;
            :) die "-$OPTARG needs a value" ;;
            *) die "unknown option -$OPTARG" ;;
        esac
    done
    shift $((OPTIND - 1))

    if (($# == 0)); then
        load_examples
    fi
    for file in "$@"; do
        [[ -r $file ]] || die "cannot read '$file'"
        # shellcheck disable=SC1090
        source "$file"
    done

    work=$(mktemp -d)
    local failures=0
    run_tests "$verbose" "$filter" || failures=$?
    exit "$failures"
}

main "$@"

# TRY IT: break slugify (remove the line with ${text#-}) and run again. Then
# write a file with a test_ function of your own and pass it as an argument.
