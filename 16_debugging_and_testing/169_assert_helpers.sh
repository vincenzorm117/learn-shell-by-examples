#!/usr/bin/env bash
# 169: Testing functions with small asserts
#
# You do not need a framework to test shell functions. An assert is a
# function that compares, prints a message when the check fails, and counts.
# Run the code under test in $( ) to capture its output, and check $? for its
# status. (bats-core is a real framework, once you outgrow this.)
#
# Run: ./run 169

# The code under test.
slugify() {
    local s=${1,,}         # lower case
    s=${s//[^a-z0-9]/-}    # anything else becomes a dash
    echo "$s"
}
is_even() { (($1 % 2 == 0)); }

passed=0 failed=0

assert_eq() {   # assert_eq EXPECTED ACTUAL DESCRIPTION
    if [[ $1 == "$2" ]]; then
        ((passed++))
    else
        ((failed++))
        printf 'FAIL: %s\n  expected: %q\n  actual:   %q\n' "$3" "$1" "$2"
    fi
}

assert_ok() {   # assert_ok COMMAND...: the command must succeed
    if "$@"; then
        ((passed++))
    else
        ((failed++))
        echo "FAIL: expected success: $*"
    fi
}

assert_eq "hello-world" "$(slugify "Hello World")" "spaces become dashes"
assert_eq "a-b" "$(slugify "a.b")" "dots become dashes"
assert_eq "x-y" "$(slugify "x, y")" "a comma and a space make one dash"
assert_ok is_even 4
assert_ok is_even 7
# Two of these fail. The first finds a real bug in slugify:
# FAIL: a comma and a space make one dash
#   expected: x-y
#   actual:   x--y
# FAIL: expected success: is_even 7
echo "$passed passed, $failed failed"   # 3 passed, 2 failed

# assert_eq "$(slugify A)" a   # PITFALL: arguments in the wrong order give
#                              # confusing messages: expected and actual swap

# TRY IT: add an assert_fails helper and check that is_even 7 fails.
