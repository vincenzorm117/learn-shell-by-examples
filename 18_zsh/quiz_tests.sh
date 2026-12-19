# Tests for quiz 18. Run them with ./quiz 18 (no need to read this file).
# Each check runs your zsh function through zcall, in a fresh zsh.

test_c01_first_and_last() {
    check_output "a c" zcall first_and_last a b c
    check_output "x x" zcall first_and_last x
    check_output "two words last one" zcall first_and_last "two words" mid "last one"
}

test_c02_nth_item() {
    check_output "banana" zcall nth_item 2 apple banana cherry
    check_output "apple" zcall nth_item 1 apple banana cherry
    check_output "big cherry" zcall nth_item 3 apple banana "big cherry"
}

test_c03_middle() {
    check_output "b c" zcall middle a b c d
    check_output "b" zcall middle a b c
    check_output "" zcall middle a b
}

test_c04_words_of() {
    check_output $'to\nbe\nor' zcall words_of "to be  or"
    check_output "single" zcall words_of "  single  "
    check_output $'*\n?' zcall words_of "* ?"
}

test_c05_count_words() {
    check_output "3" zcall count_words "  a b  c "
    check_output "1" zcall count_words "one"
    check_output "0" zcall count_words ""
}

test_c06_shout() {
    check_output "HELLO THERE" zcall shout "Hello there"
    check_output "ABC  123" zcall shout "abc  123"
}

test_c07_csv_fields() {
    check_output $'[a]\n[]\n[b]' zcall csv_fields "a,,b"
    check_output $'[red]\n[green blue]' zcall csv_fields "red,green blue"
    check_output $'[x]\n[]' zcall csv_fields "x,"
}

test_c08_join_commas() {
    check_output "a, b, c" zcall join_commas a b c
    check_output "only" zcall join_commas only
    check_output "new york, paris" zcall join_commas "new york" paris
}

test_c09_sort_numbers() {
    check_output "9 10 100" zcall sort_numbers 10 9 100
    check_output "1 2 2 3" zcall sort_numbers 2 3 1 2
}

test_c10_unique_args() {
    check_output "b a c" zcall unique_args b a b c a
    check_output "x" zcall unique_args x x x
}

test_c11_path_parts() {
    check_output $'a.txt\n/tmp/notes\n/tmp/notes/a\ntxt' zcall path_parts /tmp/notes/a.txt
    check_output $'my file.tar.gz\ndocs\ndocs/my file.tar\ngz' zcall path_parts "docs/my file.tar.gz"
}

test_c12_change_extension() {
    check_output "report.md" zcall change_extension report.txt md
    check_output "a.tar.bz2" zcall change_extension a.tar.gz bz2
    check_output "my notes.txt" zcall change_extension "my notes.md" txt
}

test_c13_list_folders() {
    check_output "" zcall list_folders
    mkdir b_dir "a dir" && touch c_file
    check_output $'a dir\nb_dir' zcall list_folders
}

test_c14_newest_files() {
    touch -t 202401010000 old.txt
    touch -t 202403010000 "new file.txt"
    touch -t 202402010000 middle.txt
    mkdir newest_folder
    check_output $'new file.txt\nmiddle.txt' zcall newest_files 2
    check_output "new file.txt" zcall newest_files 1
}

test_c15_count_with_extension() {
    check_output "0" zcall count_with_extension txt
    touch a.txt b.txt c.md
    mkdir folder.txt
    check_output "2" zcall count_with_extension txt
    check_output "1" zcall count_with_extension md
}

test_c16_tally() {
    check_output $'a 1\nb 2' zcall tally b a b
    check_output $'new york 2\nparis 1' zcall tally "new york" paris "new york"
    check_output "" zcall tally
}

test_c17_lookup() {
    check_output "2" zcall lookup b a=1 b=2
    check_output "x=y" zcall lookup eq eq=x=y
    check_status 1 zcall lookup c a=1 b=2
    check_output "" zcall lookup c a=1 b=2
}

test_c18_split_like_bash() {
    check_output "3" zcall split_like_bash "a b c"
    check_output "1" zcall split_like_bash "word"
}
