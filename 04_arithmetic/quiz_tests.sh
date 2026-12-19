# Tests for quiz 4. Run them with ./quiz 4 (no need to read this file).

test_c01_add() {
    check_output "5" add 2 3
    check_output "-2" add 3 -5
    check_output "0" add 0 0
}

test_c02_power() {
    check_output "1024" power 2 10
    check_output "1" power 7 0
}

test_c03_set_area() {
    check_output "" set_area 7 3
    set_area 7 3
    check_var area 21
    set_area 5 0
    check_var area 0
}

test_c04_is_bigger() {
    check_ok is_bigger 5 3
    check_fails is_bigger 3 5
    check_fails is_bigger 4 4
    check_ok is_bigger 10 9
}

test_c05_is_even() {
    check_ok is_even 4
    check_fails is_even 7
    check_ok is_even 0
    check_ok is_even -2
}

test_c06_in_range() {
    check_ok in_range 1
    check_ok in_range 10
    check_ok in_range 5
    check_fails in_range 0
    check_fails in_range 11
}

test_c07_divide() {
    check_output "3" divide 7 2
    check_output "-3" divide -7 2
    check_output "0" divide 1 3
}

test_c08_remainder() {
    check_output "1" remainder 7 2
    check_output "0" remainder 9 3
    check_output "-1" remainder -7 2
}

test_c09_divmod() {
    check_output "3 2" divmod 17 5
    check_output "0 4" divmod 4 5
}

test_c10_boxes_needed() {
    check_output "3" boxes_needed 21 10
    check_output "2" boxes_needed 20 10
    check_output "0" boxes_needed 0 10
    check_output "1" boxes_needed 1 10
}

test_c11_wrap() {
    check_output "2" wrap -7 3
    check_output "1" wrap 7 3
    check_output "0" wrap -6 3
    check_output "11" wrap -1 12
}

test_c12_percent_of() {
    check_output "33" percent_of 1 3
    check_output "50" percent_of 5 10
    check_output "150" percent_of 3 2
}

test_c13_clock() {
    check_output "2:05" clock 125
    check_output "0:59" clock 59
    check_output "60:00" clock 3600
}

test_c14_increment() {
    count=0
    increment
    check_var count 1
    increment
    increment
    check_var count 3
}

test_c15_add_points() {
    score=10
    add_points 5
    check_var score 15
    add_points -20
    check_var score -5
}

test_c16_double_it() {
    n=4
    double_it
    check_var n 8
    double_it
    check_var n 16
}

test_c17_take_ticket() {
    i=5
    check_output "5" take_ticket
    take_ticket >/dev/null
    check_var i 6
    check_output "6" take_ticket
}

test_c18_from_hex() {
    check_output "255" from_hex ff
    check_output "16" from_hex 10
    check_output "255" from_hex FF
}

test_c19_from_binary() {
    check_output "5" from_binary 101
    check_output "255" from_binary 11111111
    check_output "0" from_binary 0
}

test_c20_to_hex() {
    check_output "ff" to_hex 255
    check_output "10" to_hex 16
    check_output "0" to_hex 0
}

test_c21_strip_zeros() {
    check_output "8" strip_zeros 08
    check_output "10" strip_zeros 010
    check_output "0" strip_zeros 000
    check_output "42" strip_zeros 42
}

test_c22_next_month() {
    check_output "9" next_month 08
    check_output "10" next_month 09
    check_output "1" next_month 12
    check_output "2" next_month 01
}

test_c23_divide_decimal() {
    check_output "2.50" divide_decimal 10 4
    check_output "0.33" divide_decimal 1 3
    check_output "3.00" divide_decimal 1.5 0.5
}

test_c24_to_celsius() {
    check_output "100.0" to_celsius 212
    check_output "37.0" to_celsius 98.6
    check_output "-40.0" to_celsius -40
}

test_c25_is_int() {
    check_ok is_int 42
    check_ok is_int -7
    check_ok is_int 007
    check_fails is_int 3.5
    check_fails is_int ""
    check_fails is_int 12abc
    check_fails is_int "1 2"
    check_fails is_int -
}

_die_face() { [[ $1 =~ ^[1-6]$ ]]; }

test_c26_roll_die() {
    local out seen="" k
    for k in {1..200}; do
        out=$(roll_die)
        check_ok _die_face "$out"
        [[ $seen == *"$out"* ]] || seen+=$out
    done
    check_eq 6 "${#seen}" "how many different faces showed up in 200 rolls"
}

test_c27_safe_add() {
    check_output "5" safe_add 2 3
    check_output "17" safe_add 08 09
    check_stderr "not a number" safe_add 2 x
    check_fails safe_add "" 3
    check_fails safe_add 1.5 2
}
