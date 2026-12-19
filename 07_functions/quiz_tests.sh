# Tests for quiz 7. Run them with ./quiz 7 (no need to read this file).

test_c01_greet() {
    check_output "Hello, Ada!" greet Ada
    check_output "Hello, Grace Hopper!" greet "Grace Hopper"
}

test_c02_arg_count() {
    check_output "3" arg_count a "b c" d
    check_output "1" arg_count ""
    check_output "0" arg_count
}

test_c03_second() {
    check_output "b c" second a "b c" d
    check_output "" second a
}

test_c04_swap() {
    check_output "b a" swap a b
    check_output "two words one" swap one "two words"
}

test_c05_count_rest() {
    check_output "2 argument(s)" count_rest a "b c" d
    check_output "0 argument(s)" count_rest a
}

test_c06_tag() {
    check_output $'fruit: apple\nfruit: pear' tag fruit apple pear
    check_output "my tag: a b" tag "my tag" "a b"
    check_output "" tag fruit
}

test_c07_pairs() {
    check_output $'a=1\nb=2' pairs a 1 b 2
    check_output "name=Grace Hopper" pairs name "Grace Hopper"
    check_output "" pairs
}

test_c08_greet_default() {
    check_output "Hello, Ada!" greet_default Ada
    check_output "Hello, world!" greet_default
    check_output "Hello, world!" greet_default ""
}

test_c09_repeat_word() {
    check_output "hip hip" repeat_word hip 2
    check_output "ho ho ho" repeat_word ho
    check_output "la" repeat_word la 1
}

test_c10_default_color() {
    unset color
    default_color
    check_var color blue
    color=red
    default_color
    check_var color red
    color=""
    default_color
    check_var color blue
}

test_c11_is_positive() {
    check_ok is_positive 5
    check_fails is_positive 0
    check_fails is_positive -2
    check_output "" is_positive 5
}

test_c12_valid_port() {
    check_status 0 valid_port 8080
    check_status 0 valid_port 65535
    check_status 1 valid_port 0
    check_status 1 valid_port 70000
    check_status 2 valid_port http
    check_status 2 valid_port -5
    check_status 2 valid_port ""
}

test_c13_sum_args() {
    check_output "6" sum_args 1 2 3
    check_output "0" sum_args
    total=100 n=5 arg=x
    sum_args 4 5 >/dev/null
    check_var total 100
    check_var n 5
    check_var arg x
}

test_c14_with_mode() {
    mode=global
    check_output "mode: test" with_mode test
    with_mode other >/dev/null
    check_var mode global
}

test_c15_quadruple() {
    check_output "12" quadruple 3
    check_output "0" quadruple 0
}

test_c16_initials() {
    check_output "GBH" initials Grace Brewster Hopper
    check_output "a" initials ada
    check_output "" initials
}

test_c17_safe_div() {
    check_output "3" safe_div 7 2
    check_status 1 safe_div 7 0
    check_stderr "division by zero" safe_div 7 0
    check_output "" safe_div 7 0
}

test_c18_share() {
    check_output "5 items" share 10 2
    check_output "no result" share 10 0
    check_stderr "" share 10 0
}

test_c19_set_to() {
    set_to answer 42
    check_var answer 42
    set_to answer "two words"
    check_var answer "two words"
}

test_c20_increment() {
    count=5
    increment count
    check_var count 6
    increment count
    check_var count 7
    unset fresh
    increment fresh
    check_var fresh 1
}

test_c21_min_max() {
    min_max lo hi 3 -2 9 4
    check_var lo -2
    check_var hi 9
    min_max small big 7
    check_var small 7
    check_var big 7
}

test_c22_factorial() {
    check_output "120" factorial 5
    check_output "1" factorial 0
    check_output "3628800" factorial 10
}

test_c23_power() {
    check_output "1024" power 2 10
    check_output "1" power 7 0
    check_output "-27" power -3 3
}

test_c24_countdown() {
    check_output $'3\n2\n1\nliftoff' countdown 3
    check_output "liftoff" countdown 0
}

_deploy() { log_msg "starting" "now"; }
_backup() { log_msg; }
test_c25_log_msg() {
    check_output "[_deploy] starting now" _deploy
    check_output "[_backup] " _backup
}

test_c26_shout_lines() {
    check_output $'HELLO\nGOOD  BYE' shout_lines <<<$'hello\ngood  bye'
    check_output "" shout_lines </dev/null
}

test_c27_save_report() {
    check_output "" save_report out.txt
    check_file out.txt $'sales: 10\ncosts: 4'
    save_report "my report.txt"
    check_file "my report.txt" $'sales: 10\ncosts: 4'
}

test_c28_load_and_hello() {
    echo 'hello() { echo "hi from the library"; }' >lib.sh
    check_output "hi from the library" load_and_hello ./lib.sh
    mkdir "my libs"
    echo 'hello() { echo "hi again"; }' >"my libs/lib two.sh"
    check_output "hi again" load_and_hello "my libs/lib two.sh"
}
