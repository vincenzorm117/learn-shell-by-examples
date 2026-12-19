# Tests for quiz 16. Run them with ./quiz 16 (no need to read this file).

test_c01_syntax_ok() {
    printf 'for f in *; do\n    echo "$f"\ndone\n' >"good one.sh"
    printf 'if true; then\n    echo hi\n' >broken.sh
    printf 'echo "unclosed\n' >quote.sh
    printf 'touch ran.txt\n' >harmless.sh
    check_ok syntax_ok "good one.sh"
    check_fails syntax_ok broken.sh
    check_fails syntax_ok quote.sh
    check_stderr "" syntax_ok broken.sh
    check_ok syntax_ok harmless.sh
    check_no_file ran.txt
}

# The trace of a command, with a run of > at the start turned into one >.
_trace_of() {
    "$@" 2>&1 >/dev/null | sed 's/^>>*/>/'
}

test_c02_trace() {
    check_output "hi" trace echo hi
    check_output "> echo hi" _trace_of trace echo hi
    check_output "> printf %s 'a b'" _trace_of trace printf %s "a b"
}

test_c03_debug() {
    local DEBUG=1
    check_stderr "debug: loading two files" debug loading two files
    check_output "" debug loading
    DEBUG=0
    check_stderr "" debug loading
    check_ok debug loading
    unset DEBUG
    check_stderr "" debug loading
}

test_c04_assert_eq() {
    check_ok assert_eq "a b" "a b" "same"
    check_stderr "" assert_eq "a b" "a b" "same"
    check_status 1 assert_eq 3 4 "sum"
    check_stderr "FAIL: sum: expected [3], got [4]" assert_eq 3 4 "sum"
    check_stderr "FAIL: empty: expected [], got [x y]" assert_eq "" "x y" "empty"
}

test_c05_assert_status() {
    check_ok assert_status 0 true
    check_ok assert_status 3 bash -c "echo noise; exit 3"
    check_output "" assert_status 3 bash -c "echo noise; exit 3"
    check_status 1 assert_status 0 false
    check_stderr "FAIL: false: expected status 0, got 1" assert_status 0 false
    check_stderr "FAIL: grep -q x /dev/null: expected status 0, got 1" assert_status 0 grep -q x /dev/null
}

_good_test() { true; }
_bad_test() { false; }
_other_good() { [[ 1 == 1 ]]; }

test_c06_run_tests() {
    check_output $'ok _good_test\nok _other_good\n2 passed, 0 failed' run_tests _good_test _other_good
    check_ok run_tests _good_test _other_good
    check_output $'ok _good_test\nFAIL _bad_test\n1 passed, 1 failed' run_tests _good_test _bad_test
    check_status 1 run_tests _good_test _bad_test
    check_output "0 passed, 0 failed" run_tests
}

_load() { who_called_me; }
_outer() { _load; }

test_c07_who_called_me() {
    check_output "_load" _load
    check_output "_load" _outer
}

_a() { _b "$@"; }
_b() { _c "$@"; }
_c() { callers "$1"; }

test_c08_callers() {
    check_output $'_c\n_b' _b 2
    check_output $'_c\n_b\n_a' _a 3
    check_output "_c" _a 1
}
