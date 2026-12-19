# Tests for quiz 2. Run them with ./quiz 2 (no need to read this file).

test_c01_set_name() {
    set_name
    check_var name "Ada"
}

test_c02_set_greeting() {
    set_greeting
    check_var greeting "Hello there"
}

test_c03_save_arg() {
    save_arg hello
    check_var saved "hello"
    save_arg "two  spaces"
    check_var saved "two  spaces"
    save_arg ""
    check_var saved ""
}

test_c04_fix_spaces() {
    fix_spaces
    check_var msg "hello world"
}

test_c05_swap() {
    a=1 b=2
    swap
    check_var a 2
    check_var b 1
    a="x y" b=""
    swap
    check_var a ""
    check_var b "x y"
}

test_c06_versioned_name() {
    base=report version=2
    check_output "report_2" versioned_name
    base="my file" version=10
    check_output "my file_10" versioned_name
}

test_c07_plural() {
    item=apple
    check_output "apples" plural
    item=cat
    check_output "cats" plural
}

test_c08_color_or_none() {
    unset color
    check_output "none" color_or_none
    color=""
    check_output "none" color_or_none
    color=red
    check_output "red" color_or_none
}

test_c09_is_flag_set() {
    unset flag
    check_output "no" is_flag_set
    flag=""
    check_output "yes" is_flag_set
    flag=up
    check_output "yes" is_flag_set
}

test_c10_forget() {
    secret=xyz
    forget
    check_fails declare -p secret
    secret=""
    forget
    check_fails declare -p secret
}

test_c11_make_empty() {
    secret=xyz
    make_empty
    check_var secret ""
}

test_c12_default_port() {
    unset port
    default_port
    check_var port 8080
    port=""
    default_port
    check_var port 8080
    port=3000
    default_port
    check_var port 3000
}

_assign_version() { (VERSION=2.0) 2>/dev/null; }

test_c13_lock_version() {
    lock_version
    check_var VERSION 1.0
    check_fails _assign_version
}

test_c14_export_mode() {
    export_mode
    check_var APP_MODE test
    check_output "test" printenv APP_MODE
}

test_c15_export_level() {
    level=3
    export_level
    check_var level 3
    check_output "3" printenv level
}

test_c16_greet_once() {
    unset GREETING
    check_output "hi" greet_once
    greet_once >/dev/null
    check_fails declare -p GREETING
}

test_c17_with_fast_mode() {
    unset MODE
    check_output "fast" with_fast_mode printenv MODE
    with_fast_mode true
    check_fails declare -p MODE
}

test_c18_my_pid() { check_output "$$" my_pid; }

test_c19_where_am_i() {
    check_output "$PWD" where_am_i
    mkdir "sub folder" && cd "sub folder" || return 1
    check_output "$PWD" where_am_i
}

test_c20_home_notes() {
    HOME=/home/ada
    check_output "/home/ada/notes.txt" home_notes
    HOME="/Users/grace hopper"
    check_output "/Users/grace hopper/notes.txt" home_notes
}

test_c21_sum_into_total() {
    declare -i total
    sum_into_total 2 3
    check_var total 5
    sum_into_total 10 -4
    check_var total 6
}

test_c22_add_to_total() {
    declare -i total=10
    add_to_total 5
    check_var total 15
    add_to_total -20
    check_var total -5
}

test_c23_append_word() {
    sentence=hello
    append_word world
    check_var sentence "hello world"
    append_word again
    check_var sentence "hello world again"
}

test_c24_save_path() {
    local before=$PATH
    save_path /tmp/report.txt
    check_var path /tmp/report.txt
    check_eq "$before" "$PATH" "PATH, after save_path"
}

test_c25_editor_or_vi() {
    unset EDITOR
    check_output "vi" editor_or_vi
    EDITOR=""
    check_output "vi" editor_or_vi
    EDITOR=nano
    check_output "nano" editor_or_vi
}
