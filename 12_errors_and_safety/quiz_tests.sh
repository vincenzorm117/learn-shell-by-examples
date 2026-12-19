# Tests for quiz 12. Run them with ./quiz 12 (no need to read this file).

# Run a command in a subshell: with set -e, with set -u, or plain (so that
# exit only ends the subshell).
_strict_e() ( set -e; "$@" )
_strict_u() ( set -u; "$@" )
_sub() ( "$@" )

# Run a function in a new bash, sourcing the solution file again. The test
# itself runs inside $( ), where set -x would print "++ " instead of "+ ".
_fresh() {
    "$BASH" -c '
        todo() { echo "not yet implemented" >&2; : >"$QUIZ_TODO_MARK"; return 99; }
        source "$QUIZ_SOLUTION" 2>/dev/null
        "$@"' _fresh "$@"
}

# Commands for the tests to run.
_fail3() { return 3; }
_steps() {
    true
    false
    echo "not reached"
}

test_c01_greet() {
    check_output "hello, Ada" greet Ada
    check_status 2 greet
    check_stderr "usage: greet NAME" greet
    check_status 2 greet a b
}

test_c02_classify_status() {
    check_output "success" classify_status 0
    check_output "failure" classify_status 1
    check_output "usage" classify_status 2
    check_output "cannot run" classify_status 126
    check_output "not found" classify_status 127
    check_output "failure" classify_status 128
    check_output "signal 2" classify_status 130
    check_output "signal 15" classify_status 143
}

test_c03_first_failure() {
    check_output "all ok" first_failure true true
    check_output "failed: false" first_failure true false _fail3
    check_status 3 first_failure true _fail3 false
    check_output "all ok" first_failure
}

test_c04_count_big() {
    check_output "2" _strict_e count_big 5 20 30
    check_output "1" _strict_e count_big 11
    check_output "0" _strict_e count_big
}

test_c05_get_port() {
    printf 'host=example\nport=8080\nuser=ada\n' >good.conf
    printf 'host=example\n' >bad.conf
    check_output "8080" _strict_e get_port good.conf
    check_status 1 _strict_e get_port bad.conf
    check_stderr "error: no port in bad.conf" _strict_e get_port bad.conf
    check_stderr "error: no port in missing.conf" _strict_e get_port missing.conf
}

test_c06_greet_strict() {
    check_output "hello, Ada" _strict_u greet_strict Ada
    check_output "hello, stranger" _strict_u greet_strict
}

test_c07_is_set() {
    local set_but_empty=""
    local set_to_text="x"
    check_ok is_set set_but_empty
    check_ok is_set set_to_text
    check_fails is_set no_such_variable_here
}

test_c08_upper_file() {
    printf 'abc\nHello 1\n' >"my file.txt"
    check_output $'ABC\nHELLO 1' upper_file "my file.txt"
    check_fails upper_file missing.txt
    check_output "" upper_file missing.txt
}

test_c09_with_temp_dir() {
    local here=$PWD where
    _record() { pwd >"$here/where"; touch made.txt; return 4; }
    check_status 4 with_temp_dir _record
    where=$(<"$here/where")
    check_eq "$here" "$PWD" "the current folder after with_temp_dir"
    [[ $where != "$here" ]] || check_eq "a new folder" "$where" "the folder the command ran in"
    check_no_file "$where"
    check_output "hi" with_temp_dir echo hi
}

test_c10_report_failure() {
    check_stderr "failed: false" report_failure _steps
    check_status 1 report_failure _steps
    check_output "" report_failure _steps
    check_output "fine" report_failure echo fine
    check_stderr "" report_failure echo fine
}

test_c11_traced() {
    check_stderr "+ echo hi" _fresh traced echo hi
    check_output "hi" _fresh traced echo hi
    check_stderr "+ printf '%s\n' 'a b'" _fresh traced printf '%s\n' "a b"
}

test_c12_traced_arrow() {
    check_stderr "> echo hi" _fresh traced_arrow echo hi
    check_output "hi" _fresh traced_arrow echo hi
}

test_c13_die() {
    check_status 1 _sub die "bad thing"
    check_stderr "error: bad thing" _sub die bad thing
    check_status 3 _sub die 3 no config
    check_stderr "error: no config" _sub die 3 no config
    check_output "" _sub die oops
}

test_c14_checked_cd() {
    local here=$PWD
    mkdir "sub folder"
    check_status 1 _sub checked_cd nope
    check_stderr "error: cannot enter nope" _sub checked_cd nope
    checked_cd "sub folder"
    check_eq "$here/sub folder" "$PWD" "the current folder after checked_cd"
}

test_c15_have_all() {
    check_ok have_all ls sort
    check_fails have_all ls no_such_tool_1 no_such_tool_2
    check_stderr $'missing: no_such_tool_1\nmissing: no_such_tool_2' have_all ls no_such_tool_1 no_such_tool_2
}

test_c16_pick_tool() {
    check_output "sort" pick_tool no_such_tool_x sort awk
    check_fails pick_tool no_such_tool_x
    check_output "" pick_tool no_such_tool_x
}
