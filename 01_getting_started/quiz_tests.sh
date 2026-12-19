# Tests for quiz 1. Run them with ./quiz 1 (no need to read this file).

# Runs a command, then prints X, so a test can see whether a newline was printed.
_then_x() {
    "$@"
    printf X
}

test_c01_hello() { check_output "Hello, world" hello; }
test_c02_two_lines() { check_output $'first\nsecond' two_lines; }
test_c03_two_lines_one_command() { check_output $'first\nsecond' two_lines_one_command; }
test_c04_spaced() { check_output "a   b" spaced; }
test_c05_no_newline() { check_output "readyX" _then_x no_newline; }
test_c06_literal_dollar() { check_output '$HOME is a variable' literal_dollar; }
test_c07_quotes() { check_output 'She said "hi"' quotes; }
test_c08_tab_separated() { check_output $'name\tage' tab_separated; }

test_c09_greet() {
    check_output "Hello, Ada!" greet Ada
    check_output "Hello, Grace Hopper!" greet "Grace Hopper"
}

test_c10_pad_right() {
    check_output "ab    |" pad_right ab
    check_output "abcdef|" pad_right abcdef
}

test_c11_pad_left() {
    check_output "    ab|" pad_left ab
    check_output "abcdefg|" pad_left abcdefg
}

test_c12_zero_pad() {
    check_output "007" zero_pad 7
    check_output "042" zero_pad 42
    check_output "1234" zero_pad 1234
}

test_c13_two_decimals() {
    check_output "3.14" two_decimals 3.14159
    check_output "2.00" two_decimals 2
}

test_c14_hex() {
    check_output "ff" hex 255
    check_output "10" hex 16
}

test_c15_percent() { check_output "50%" percent 50; }

test_c16_price() {
    check_output '$5.00' price 5
    check_output '$0.25' price 0.25
}

test_c17_table_row() {
    check_output "ada       97" table_row ada 97
    check_output "bob        8" table_row bob 8
}

test_c18_one_per_line() {
    check_output $'a\nb c\nd' one_per_line a "b c" d
}

test_c19_bullet_list() {
    check_output $'- milk\n- eggs' bullet_list milk eggs
}

test_c20_dash_n() { check_output "-n" dash_n; }
test_c21_backslashes() { check_output 'C:\temp\new' backslashes; }

test_c22_print_exactly() {
    check_output "-e" print_exactly -e
    check_output '100% \n' print_exactly '100% \n'
    check_output "  two  spaces  " print_exactly "  two  spaces  "
}

test_c23_complain() {
    check_stderr "oops" complain
    check_output "" complain
}

test_c24_both_streams() {
    check_output "result" both_streams
    check_stderr "log" both_streams
}

test_c25_fail_quietly() {
    check_fails fail_quietly
    check_output "" fail_quietly
}

test_c26_status_of_false() { check_output "1" status_of_false; }
test_c27_report_status() { check_output "status was 1" report_status; }
