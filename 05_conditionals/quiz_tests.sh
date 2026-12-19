# Tests for quiz 5. Run them with ./quiz 5 (no need to read this file).

test_c01_say_if_true() {
    check_output "yes" say_if_true true
    check_output "no" say_if_true false
    check_output "no" say_if_true test a = b
}

test_c02_sign() {
    check_output "positive" sign 5
    check_output "negative" sign -3
    check_output "zero" sign 0
}

test_c03_grade() {
    check_output "A" grade 95
    check_output "B" grade 80
    check_output "C" grade 79
    check_output "F" grade 0
}

test_c04_is_empty() {
    check_ok is_empty ""
    check_ok is_empty
    check_fails is_empty "a b"
    check_fails is_empty "="
}

test_c05_same_text() {
    check_ok same_text "a b" "a b"
    check_ok same_text "" ""
    check_fails same_text "a" "a "
    check_fails same_text "abc" "a*"
}

test_c06_both_set() {
    check_ok both_set a b
    check_fails both_set "" b
    check_fails both_set a ""
}

test_c07_has_value() {
    check_output "set" has_value "x y"
    check_output "empty" has_value ""
    check_output "set" has_value " "
}

test_c08_sorts_first() {
    check_output "apple" sorts_first pear apple
    check_output "apple" sorts_first apple pear
    check_output "10" sorts_first 9 10
}

test_c09_is_txt() {
    check_ok is_txt notes.txt
    check_ok is_txt "my notes.txt"
    check_fails is_txt notes.txt.bak
    check_fails is_txt txt
}

test_c10_contains() {
    check_ok contains "hello world" "o w"
    check_ok contains "a*b" "*"
    check_fails contains "abc" "*"
    check_fails contains "abc" "abcd"
}

test_c11_starts_with() {
    check_ok starts_with "hello" "he"
    check_ok starts_with "hello" ""
    check_fails starts_with "hello" "lo"
    check_fails starts_with "hello" "h?"
}

test_c12_is_hidden() {
    check_ok is_hidden .bashrc
    check_ok is_hidden ...
    check_fails is_hidden .
    check_fails is_hidden ..
    check_fails is_hidden a.txt
}

test_c13_max() {
    check_output "10" max 10 9
    check_output "-3" max -5 -3
    check_output "4" max 4 4
}

test_c14_is_adult() {
    check_ok is_adult 18
    check_ok is_adult 100
    check_fails is_adult 9
}

test_c15_in_range() {
    check_ok in_range 5 1 10
    check_ok in_range 1 1 10
    check_ok in_range 10 1 10
    check_fails in_range 11 1 10
}

test_c16_is_even() {
    check_ok is_even 4
    check_ok is_even 0
    check_fails is_even 7
    check_ok is_even -2
}

test_c17_compare() {
    check_output "less" compare 9 10
    check_output "equal" compare 3 3
    check_output "greater" compare 10 -10
}

test_c18_file_kind() {
    mkdir "my folder"
    echo hi >"a file"
    check_output "file" file_kind "a file"
    check_output "folder" file_kind "my folder"
    check_output "missing" file_kind nothing
}

test_c19_has_content() {
    echo hi >full
    : >empty
    mkdir dir
    check_ok has_content full
    check_fails has_content empty
    check_fails has_content dir
    check_fails has_content missing
}

test_c20_newer() {
    touch -t 202001010000 old
    touch -t 202101010000 "new one"
    check_output "new one" newer old "new one"
    check_output "new one" newer "new one" old
}

test_c21_make_once() {
    make_once fresh
    check_file fresh "new"
    echo keep >kept
    make_once kept
    check_file kept "keep"
}

test_c22_require_arg() {
    check_output "hello" require_arg hello
    check_status 1 require_arg ""
    check_stderr "missing argument" require_arg ""
    check_output "" require_arg ""
}

test_c23_first_ok() {
    check_ok first_ok true false
    check_ok first_ok false true
    check_fails first_ok false false
}

test_c24_safe_check() {
    check_output "small" safe_check 3
    check_output "small" safe_check 10
    check_output "big" safe_check 11
}

test_c25_not_a_folder() {
    mkdir dir
    touch file
    check_fails not_a_folder dir
    check_ok not_a_folder file
    check_ok not_a_folder missing
}

test_c26_expect_failure() {
    check_ok expect_failure false
    check_fails expect_failure true
    check_ok expect_failure test 1 = 2
}

test_c27_day_type() {
    check_output "weekday" day_type Mon
    check_output "weekday" day_type Fri
    check_output "weekend" day_type Sun
    check_output "unknown" day_type Monday
}

test_c28_http_class() {
    check_output "ok" http_class 200
    check_output "redirect" http_class 301
    check_output "client error" http_class 404
    check_output "server error" http_class 503
    check_output "unknown" http_class 2000
    check_output "unknown" http_class 2
}

test_c29_yes_no() {
    check_output "yes" yes_no y
    check_output "yes" yes_no YeS
    check_output "no" yes_no N
    check_output "no" yes_no no
    check_output "invalid" yes_no yess
    check_output "invalid" yes_no ""
}

test_c30_countdown() {
    check_output $'3\n2\n1' countdown 3
    check_output $'2\n1' countdown 2
    check_output "1" countdown 1
    check_output "" countdown 4
}

test_c31_labels() {
    check_output $'capital\nlong\nplural' labels Apples
    check_output $'capital\nplural' labels Dogs
    check_output "long" labels window
    check_output "" labels cat
}

test_c32_switch() {
    check_output "on" switch true
    check_output "off" switch false
}

test_c33_truncate_file() {
    truncate_file new
    check_file new ""
    echo "old text" >"my file"
    truncate_file "my file"
    check_file "my file" ""
}
