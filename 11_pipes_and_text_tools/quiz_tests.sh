# Tests for quiz 11. Run them with ./quiz 11 (no need to read this file).

test_c01_sort_output_of() {
    check_output $'a\nb\nc' sort_output_of printf '%s\n' c a b
    check_status 3 sort_output_of sh -c 'echo x; exit 3'
    check_status 0 sort_output_of true
}

test_c02_only_errors() {
    check_output $'ERROR one\nan ERROR here' only_errors <<<$'INFO x\nERROR one\nerror lower\nan ERROR here'
    check_output "" only_errors <<<"all fine"
}

test_c03_count_matches() {
    check_output "3" count_matches disk <<<$'disk full\nDisk ok\ncpu\nDISK again'
    check_output "0" count_matches net <<<$'disk full\ncpu'
    check_output "1" count_matches "-v" <<<$'a -v b\nc'
}

test_c04_drop_comments() {
    check_output $'a=1\nb=2 # note' drop_comments <<<$'# header\na=1\n\n#another\nb=2 # note\n'
    check_output "" drop_comments <<<$'# only\n'
}

test_c05_has_word() {
    check_ok has_word cat <<<"the cat sat"
    check_fails has_word ca <<<"the cat sat"
    check_fails has_word cat <<<"catalog"
    check_output "" has_word cat <<<"the cat sat"
}

test_c06_numbers_only() {
    check_output $'12\n7' numbers_only <<<"box 12, shelf 7"
    check_output $'2024\n1\n3' numbers_only <<<$'in 2024\nno numbers\n1 to 3'
}

test_c07_swap_names() {
    check_output $'Ada Lovelace\nGrace Hopper' swap_names <<<$'Lovelace, Ada\nHopper, Grace'
    check_output "Edsger W. Dijkstra" swap_names <<<"Dijkstra, Edsger W."
}

test_c08_squeeze_spaces() {
    check_output "a b" squeeze_spaces <<<"  a   b  "
    check_output $'one two three\nx' squeeze_spaces <<<$'one two    three\n x'
}

test_c09_line_n() {
    check_output "two" line_n 2 <<<$'one\ntwo\nthree'
    check_output "one" line_n 1 <<<$'one\ntwo\nthree'
    check_output "" line_n 5 <<<$'one\ntwo'
}

test_c10_between_markers() {
    check_output $'a\nb' between_markers <<<$'x\nBEGIN\na\nb\nEND\ny'
    check_output $'c\n  BEGIN' between_markers <<<$'BEGIN\nc\n  BEGIN\nEND'
}

test_c11_second_column() {
    check_output $'36\n45' second_column <<<$'ada 36 london\ngrace     45   ny'
    check_output "" second_column <<<"single"
}

test_c12_sum_column() {
    check_output "42" sum_column <<<$'ada 30\ngrace 12'
    check_output "0" sum_column </dev/null
    check_output "5" sum_column <<<$'a 10\nb -5'
}

test_c13_more_than() {
    check_output $'grace\nlinus' more_than 40 <<<$'ada 36\ngrace 45\nlinus 100'
    check_output "" more_than 200 <<<$'ada 36\ngrace 45'
    check_output "ada" more_than 9 <<<$'ada 10\nbob 9'
}

test_c14_csv_field() {
    check_output $'age\n36' csv_field 2 <<<$'name,age,city\nada,36,london'
    check_output $'city\nnew york' csv_field 3 <<<$'name,age,city\ngrace,45,new york'
}

test_c15_upper() {
    check_output $'HELLO, WORLD!\nABC 123' upper <<<$'Hello, world!\nabc 123'
}

test_c16_digits_only() {
    check_output "5550101" digits_only <<<"tel: 555-0101"
    check_output $'12\n\n3' digits_only <<<$'a1b2\nnone\n3'
}

test_c17_unique_sorted() {
    check_output $'apple\nfig\npear' unique_sorted <<<$'pear\napple\npear\nfig\napple'
    check_output "one" unique_sorted <<<"one"
}

test_c18_sort_by_age() {
    check_output $'bo 9\nada 10\ngrace 45' sort_by_age <<<$'ada 10\ngrace 45\nbo 9'
    check_output $'x 1\ny 2' sort_by_age <<<$'y 2\nx 1'
}

test_c19_max_value() {
    check_output "100" max_value <<<$'9\n100\n42'
    check_output "-3" max_value <<<$'-10\n-3\n-20'
}

test_c20_count_lines() {
    check_output "3" count_lines <<<$'a\nb\nc'
    check_output "0" count_lines </dev/null
}

test_c21_without_header() {
    check_output $'ada,36\ngrace,45' without_header <<<$'name,age\nada,36\ngrace,45'
    check_output "" without_header <<<"name,age"
}

test_c22_last_two() {
    check_output $'4\n5' last_two <<<$'1\n2\n3\n4\n5'
    check_output "only" last_two <<<"only"
}

test_c23_find_sh_files() {
    mkdir -p bin lib/deep "odd.sh"
    touch bin/run.sh lib/deep/util.sh top.sh notes.txt "lib/with space.sh"
    check_output $'./bin/run.sh\n./lib/deep/util.sh\n./lib/with space.sh\n./top.sh' find_sh_files
}

test_c24_remove_tmp_files() {
    mkdir -p cache/inner
    touch a.tmp "my notes.tmp" cache/inner/b.tmp keep.txt cache/keep.tmp.txt
    remove_tmp_files
    check_no_file a.tmp
    check_no_file "my notes.tmp"
    check_no_file cache/inner/b.tmp
    check_file keep.txt ""
    check_file cache/keep.tmp.txt ""
}

test_c25_join_with_commas() {
    check_output "ada,grace,linus" join_with_commas <<<$'ada\ngrace\nlinus'
    check_output "one" join_with_commas <<<"one"
}

test_c26_word_counts() {
    check_output $'pear 3\napple 2\nfig 1' word_counts <<<$'pear\napple\npear\nfig\napple\npear'
    check_output $'a 1\nb 1' word_counts <<<$'b\na'
}

test_c27_top_word() {
    check_output "the" top_word <<<$'The cat and the dog.\nTHE end, cat!'
    check_output "apple" top_word <<<"pear apple"
    check_output "go" top_word <<<"...go, go, GO!"
}
