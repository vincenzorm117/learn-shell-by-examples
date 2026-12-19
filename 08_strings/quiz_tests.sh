# Tests for quiz 8. Run them with ./quiz 8 (no need to read this file).

test_c01_str_length() {
    check_output "5" str_length hello
    check_output "3" str_length "a b"
    check_output "0" str_length ""
}

test_c02_first_char() {
    check_output "h" first_char hello
    check_output " " first_char " x"
    check_output "" first_char ""
}

test_c03_last_n() {
    check_output "llo" last_n hello 3
    check_output "b c" last_n "a b c" 3
    check_output "hello" last_n hello 5
}

test_c04_strip_ends() {
    check_output "hi" strip_ends "[hi]"
    check_output " a b " strip_ends "( a b )"
    check_output "" strip_ends "ab"
}

test_c05_greet() {
    check_output "Hello, Ada!" greet Ada
    check_output "Hello, world!" greet ""
    check_output "Hello, world!" greet
}

test_c06_port_or_default() {
    unset PORT
    check_output "8080" port_or_default
    PORT=3000
    check_output "3000" port_or_default
    PORT=""
    check_output "" port_or_default
}

test_c07_default_color() {
    unset COLOR
    default_color
    check_var COLOR blue
    COLOR=""
    default_color
    check_var COLOR blue
    COLOR=red
    default_color
    check_var COLOR red
    check_output "" default_color
}

test_c08_verbose_flag() {
    check_output "--verbose" verbose_flag yes
    check_output "--verbose" verbose_flag " "
    check_output "" verbose_flag ""
}

test_c09_file_name() {
    check_output "c.txt" file_name /a/b/c.txt
    check_output "my file.md" file_name "dir/sub dir/my file.md"
    check_output "plain" file_name plain
}

test_c10_folder_name() {
    check_output "/a/b" folder_name /a/b/c.txt
    check_output "a" folder_name a/b
    check_output "my dir" folder_name "my dir/x y"
}

test_c11_extension() {
    check_output "jpg" extension photo.jpg
    check_output "gz" extension archive.tar.gz
    check_output "" extension README
}

test_c12_strip_extension() {
    check_output "archive.tar" strip_extension archive.tar.gz
    check_output "my file" strip_extension "my file.txt"
    check_output "README" strip_extension README
}

test_c13_strip_v() {
    check_output "1.2" strip_v v1.2
    check_output "1.2" strip_v 1.2
    check_output "1v" strip_v v1v
}

test_c14_underscores() {
    check_output "a_b__c" underscores "a b  c"
    check_output "_x_" underscores " x "
    check_output "" underscores ""
}

test_c15_replace_first() {
    check_output "a+b-c" replace_first a-b-c - +
    check_output "axb*c" replace_first 'a*b*c' '*' x
    check_output "x y" replace_first "x ? y" " ?" ""
}

test_c16_no_digits() {
    check_output "abc" no_digits a1b22c
    check_output "" no_digits 123
    check_output "a b" no_digits "a 9b"
}

test_c17_upper() {
    check_output "HELLO WORLD" upper "hello world"
    check_output "ABC-123" upper aBc-123
}

test_c18_capitalize() {
    check_output "Hello world" capitalize "hELLO wORLD"
    check_output "A" capitalize a
    check_output "" capitalize ""
}

test_c19_same_ignoring_case() {
    check_ok same_ignoring_case Yes yES
    check_fails same_ignoring_case yes no
    check_fails same_ignoring_case "a" "a "
    check_output "" same_ignoring_case a A
}

test_c20_value_of() {
    FRUIT=apple
    check_output "apple" value_of FRUIT
    greeting="hello   there"
    check_output "hello   there" value_of greeting
}

test_c21_conf_names() {
    check_output "" conf_names
    conf_b=2
    conf_a=1
    conf_empty=""
    check_output $'conf_a\nconf_b\nconf_empty' conf_names
}

test_c22_pad4() {
    pad4 42
    check_var PADDED 0042
    pad4 12345
    check_var PADDED 12345
    check_output "" pad4 1
}

test_c23_set_var() {
    set_var greeting "hi there"
    check_var greeting "hi there"
    set_var other '*'
    check_var other '*'
}

test_c24_field() {
    check_output "b" field "a,b,c" 2
    check_output "x y" field "x y,z" 1
    check_output "" field "a,,c" 2
}

test_c25_count_fields() {
    check_output "3" count_fields "a,b,c"
    check_output "3" count_fields "a,,c"
    check_output "1" count_fields "one field"
    check_output "0" count_fields ""
}

test_c26_reformat_date() {
    check_output "15/03/2024" reformat_date 2024-03-15
    check_fails reformat_date 2024-3-15
    check_fails reformat_date "x2024-03-15"
    check_output "" reformat_date 15/03/2024
}

test_c27_is_identifier() {
    check_ok is_identifier abc
    check_ok is_identifier _x1
    check_fails is_identifier 1abc
    check_fails is_identifier "a b"
    check_fails is_identifier ""
}

test_c28_trim() {
    check_output "hi there" trim "  hi there  "
    check_output "x" trim $'\t\n x \n'
    check_output "" trim "   "
}

test_c29_repeat() {
    check_output "ababab" repeat ab 3
    check_output "-" repeat - 1
    check_output "" repeat x 0
}

test_c30_underline() {
    check_output $'Title\n=====' underline Title
    check_output $'a b\n===' underline "a b"
}

test_c31_reverse() {
    check_output "olleh" reverse hello
    check_output "c b a" reverse "a b c"
    check_output "" reverse ""
}

test_c32_count_char() {
    check_output "4" count_char mississippi s
    check_output "2" count_char "a*b*" "*"
    check_output "0" count_char "abc" "?"
}

test_c33_sort_words() {
    check_output $'Apple\nbanana\npear' sort_words pear Apple banana
    check_output $'a b\na c' sort_words "a c" "a b"
}

test_c34_first_in_order() {
    check_output "apple" first_in_order pear apple
    check_output "ab" first_in_order ab abc
    check_output "same" first_in_order same same
}
