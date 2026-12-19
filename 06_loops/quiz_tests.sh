# Tests for quiz 6. Run them with ./quiz 6 (no need to read this file).

test_c01_greet_all() {
    check_output $'Hello, Ada!\nHello, Grace Hopper!' greet_all Ada "Grace Hopper"
    check_output "" greet_all
}

test_c02_count_words() {
    check_output "3" count_words "a b c"
    check_output "2" count_words "  lots   of"
    check_output "0" count_words ""
}

test_c03_list_txt() {
    check_output "" list_txt
    touch "b c.txt" a.txt notes.md
    check_output $'a.txt\nb c.txt' list_txt
}

test_c04_count_entries() {
    check_output "0" count_entries
    touch a "b c" .hidden
    mkdir folder
    check_output "3" count_entries
}

test_c05_count_to() {
    check_output $'1\n2\n3' count_to 3
    check_output "1" count_to 1
    check_output "" count_to 0
}

test_c06_count_down_by() {
    check_output $'10\n7\n4\n1' count_down_by 10 3
    check_output $'6\n3' count_down_by 6 3
    check_output "" count_down_by 0 1
}

test_c07_sum_to() {
    check_output "55" sum_to 10
    check_output "1" sum_to 1
    check_output "0" sum_to 0
}

test_c08_triangle() {
    check_output $'*\n**\n***' triangle 3
    check_output "*" triangle 1
    check_output "" triangle 0
}

test_c09_collatz_steps() {
    check_output "8" collatz_steps 6
    check_output "0" collatz_steps 1
    check_output "111" collatz_steps 27
}

test_c10_digit_sum() {
    check_output "10" digit_sum 1234
    check_output "9" digit_sum 9
    check_output "0" digit_sum 0
}

test_c11_power_above() {
    check_output "128" power_above 100
    check_output "256" power_above 128
    check_output "1" power_above 0
}

test_c12_first_negative() {
    check_output "-3" first_negative 4 -3 7 -8
    check_output "" first_negative 1 2 3
    check_output "" first_negative
}

test_c13_skip_empty() {
    check_output $'a\nb c\nd' skip_empty a "" "b c" "" d
    check_output "" skip_empty "" ""
}

test_c14_find_pair() {
    check_output "1 6" find_pair 7 1 3 4 6
    check_output "3 4" find_pair 7 3 4 1 6
    check_output "none" find_pair 8 4 1 2
    check_output "4 4" find_pair 8 4 4
}

test_c15_number_lines() {
    check_output $'1: a\n2:   b \\ c\n3: last' number_lines <<<$'a\n  b \\ c\nlast'
    check_output $'1: one\n2: two' number_lines < <(printf 'one\ntwo')
    check_output "" number_lines < /dev/null
}

test_c16_count_lines() {
    check_output "3" count_lines <<<$'a\n\nc'
    check_output "2" count_lines < <(printf 'one\ntwo')
    check_output "0" count_lines < /dev/null
}

test_c17_longest_line() {
    check_output "  middle  " longest_line <<<$'short\n  middle  \ntiny'
    check_output "abc" longest_line <<<$'abc\nxyz'
    check_output 'a\b' longest_line <<<'a\b'
}

test_c18_name_ages() {
    check_output $'Ada is 36\nGrace Hopper is 85' name_ages <<<$'Ada:36\nGrace Hopper:85'
    check_output "" name_ages < /dev/null
}

test_c19_join_commas() {
    check_output "a,b c,d" join_commas a "b c" d
    check_output "solo" join_commas solo
    check_output "" join_commas
}

test_c20_last_arg() {
    check_output "c d" last_arg a b "c d"
    check_output "only" last_arg only
    check_output "" last_arg
}

test_c21_longest_arg() {
    check_output "banana" longest_arg fig banana apple
    check_output "ab" longest_arg ab cd
    check_output "a b c" longest_arg "a b c" abcd
}

test_c22_evens() { check_output "0 2 4 6 8 10 12 14 16 18 20" evens; }

test_c23_range() {
    check_output $'3\n4\n5' range 3 5
    check_output "7" range 7 7
    check_output "" range 5 3
}

test_c24_sum_numbers() {
    sum_numbers
    check_var total 42
}

test_c25_choose() {
    check_output "pear" choose apple pear plum <<<"2"
    check_output "apple" choose apple pear <<<$'7\n1'
    check_output "big fig" choose "big fig" <<<"1"
    check_output "" choose apple pear <<<"9"
}
