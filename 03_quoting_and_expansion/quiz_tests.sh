# Tests for quiz 3. Run them with ./quiz 3 (no need to read this file).

test_c01_cost_literal() { check_output 'Cost: $5 for $name' cost_literal; }

test_c02_single_quoted() {
    check_output "'Ada'" single_quoted Ada
    check_output "'two words'" single_quoted "two words"
    check_output "'\$HOME'" single_quoted '$HOME'
}

test_c03_greet_quoted() {
    check_output 'Hello, "Ada"!' greet_quoted Ada
    check_output 'Hello, "Grace  Hopper"!' greet_quoted "Grace  Hopper"
}

test_c04_total_dollars() {
    check_output 'Total: $5' total_dollars 5
    check_output 'Total: $12.50' total_dollars 12.50
}

test_c05_whose_turn() {
    check_output "It's Ada's turn" whose_turn Ada
    check_output "It's Mary Ann's turn" whose_turn "Mary Ann"
}

test_c06_tab_join() {
    check_output $'name\tage' tab_join name age
    check_output $'a  b\tc' tab_join "a  b" c
}

test_c07_set_newline() {
    set_newline
    check_var nl $'\n'
}

test_c08_set_quote() {
    set_quote
    check_var quote "'"
}

test_c09_squeeze() {
    check_output "a b" squeeze "  a   b  "
    check_output "one two three" squeeze $'one\ttwo\nthree'
    check_output "" squeeze "   "
}

test_c10_word_count() {
    check_output "3" word_count "one two  three"
    check_output "1" word_count "  single  "
    check_output "0" word_count ""
}

test_c11_one_word() {
    check_output "1" one_word "one two three"
    check_output "1" one_word ""
}

test_c12_print_star() {
    check_output "*" print_star
    touch a.txt b.txt
    check_output "*" print_star
}

test_c13_txt_count() {
    touch a.txt b.txt notes.md
    check_output "2" txt_count
    touch "my notes.txt"
    check_output "3" txt_count
}

test_c14_list_txt() {
    touch a.txt "my notes.txt" b.md
    check_output $'a.txt\nmy notes.txt' list_txt
}

test_c15_make_file() {
    make_file "my file.txt"
    check_file "my file.txt" ""
    check_no_file "my"
    make_file "*"
    check_file "*" ""
}

test_c16_remove_file() {
    touch "a b" a b keep.txt
    remove_file "a b"
    check_no_file "a b"
    check_file a ""
    check_file b ""
    touch "*"
    remove_file "*"
    check_no_file "*"
    check_file keep.txt ""
}

test_c17_three_files() { check_output "file1.txt file2.txt file3.txt" three_files; }
test_c18_countdown() { check_output "10 9 8 7 6 5 4 3 2 1" countdown; }
test_c19_combos() { check_output "x1 x2 x3 y1 y2 y3" combos; }

test_c20_backup_names() {
    check_output "app.conf app.conf.bak" backup_names app.conf
    check_output "my file my file.bak" backup_names "my file"
}

test_c21_home_docs() {
    HOME=/home/ada
    check_output "/home/ada/docs" home_docs
    HOME=/Users/grace
    check_output "/Users/grace/docs" home_docs
}

test_c22_literal_tilde() { check_output "~" literal_tilde; }

test_c23_set_os() {
    set_os
    check_var os "$(uname -s)"
}

test_c24_capture_text() {
    capture_text
    check_var text $'one\ntwo'
}

test_c25_answer_and_status() {
    answer_and_status
    check_var answer 42
    check_var status 3
}

test_c26_glob_from_variable() {
    touch a.txt b.txt c.md
    glob_from_variable >/dev/null
    check_var pattern '*.txt'
    check_output "a.txt b.txt" glob_from_variable
}

test_c27_count_args() {
    check_output "3" count_args a b c
    check_output "2" count_args "a b" c
    check_output "0" count_args
    check_output "1" count_args ""
}

test_c28_pass_along() {
    check_output "2" pass_along "a b" c
    check_output "3" pass_along "" "" ""
    check_output "0" pass_along
}

test_c29_as_one() {
    check_output "1" as_one a b c
    check_output "1" as_one "a b" c
}

test_c30_join_commas() {
    check_output "a,b c,d" join_commas a "b c" d
    check_output "solo" join_commas solo
}

test_c31_set_colors() {
    check_output "3 dark blue" set_colors
    check_output "3 dark blue" set_colors x y z w
}
