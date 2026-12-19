# Worked answers for quiz 16: Debugging and testing
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Succeed if the bash script in the file $1 has no syntax errors, and fail
# if it has any. Never run the script. Print nothing, not even the error.
# (Lesson 166)
syntax_ok() {
    "$BASH" -n "$1" 2>/dev/null
}

# 2. Run the command "$@" with tracing on for that command only, using the
# trace prefix "> ". `trace echo hi` prints hi on stdout and exactly one
# line on stderr: > echo hi
# (Inside $( ), bash repeats the first character of PS4, so the quiz may see
# ">> echo hi". The test accepts that.) (Lesson 167)
trace() {
    (
        PS4='> '
        set -x
        "$@"
    )
}

# 3. Print "debug: " and then all the arguments on stderr, but only when the
# variable DEBUG is set to 1. Otherwise print nothing. Always return 0.
# (Lesson 167)
debug() {
    if [[ ${DEBUG:-} == 1 ]]; then
        echo "debug: $*" >&2
    fi
    return 0
}

# 4. assert_eq EXPECTED ACTUAL MESSAGE: if the two are equal, print nothing
# and return 0. If not, print on stderr:
#   FAIL: MESSAGE: expected [EXPECTED], got [ACTUAL]
# and return 1. (Lesson 169)
assert_eq() {
    if [[ $1 == "$2" ]]; then
        return 0
    fi
    echo "FAIL: $3: expected [$1], got [$2]" >&2
    return 1
}

# 5. assert_status N COMMAND...: run the command, hiding its output. If its
# exit status is N, return 0 quietly. If not, print on stderr:
#   FAIL: COMMAND...: expected status N, got M
# and return 1. (Lesson 169)
assert_status() {
    local expected=$1 actual
    shift
    "$@" >/dev/null 2>&1
    actual=$?
    if ((actual == expected)); then
        return 0
    fi
    echo "FAIL: $*: expected status $expected, got $actual" >&2
    return 1
}

# 6. run_tests NAME...: each argument names a test function. Run each one.
# Print "ok NAME" if it returned 0 and "FAIL NAME" if not, then a last line
# "P passed, F failed". Return 1 if any test failed. (Lesson 169)
run_tests() {
    local name passed=0 failed=0
    for name in "$@"; do
        if "$name"; then
            echo "ok $name"
            ((passed++))
        else
            echo "FAIL $name"
            ((failed++))
        fi
    done
    echo "$passed passed, $failed failed"
    ((failed == 0))
}

# 7. Print the name of the function that called this one. If a function
# named load calls who_called_me, it prints: load (Lesson 170)
who_called_me() {
    echo "${FUNCNAME[1]}"
}

# 8. Print the names of the $1 functions above this one on the call stack,
# nearest first, one per line. If a calls b and b calls callers 2, it prints
# b, then a. (Lesson 170)
callers() {
    local i
    for ((i = 1; i <= $1; i++)); do
        echo "${FUNCNAME[i]}"
    done
}
