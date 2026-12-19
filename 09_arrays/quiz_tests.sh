# Tests for quiz 9. Run them with ./quiz 9 (no need to read this file).

test_c01_make_colors() {
    make_colors
    check_eq "3" "${#COLORS[@]}" "the number of elements"
    check_eq "red|green|blue" "${COLORS[0]}|${COLORS[1]}|${COLORS[2]}" "the elements"
}

test_c02_count_items() {
    check_output "3" count_items a "b c" d
    check_output "1" count_items ""
    check_output "0" count_items
}

test_c03_last_item() {
    check_output "b c" last_item a "b c"
    check_output "only" last_item only
}

test_c04_add_fruit() {
    FRUITS=(apple)
    add_fruit "star fruit"
    check_eq "2" "${#FRUITS[@]}" "the number of elements"
    check_eq "star fruit" "${FRUITS[1]}" "the new element"
    FRUITS=()
    add_fruit ""
    check_eq "1" "${#FRUITS[@]}" "the number of elements after adding an empty string"
}

test_c05_bracket_each() {
    check_output $'[a]\n[b c]' bracket_each a "b c"
    check_output "[]" bracket_each ""
    check_output "[*]" bracket_each "*"
}

test_c06_join_commas() {
    check_output "a,b c" join_commas a "b c"
    check_output "x" join_commas x
    check_output "" join_commas
}

test_c07_contains() {
    check_ok contains "b c" a "b c"
    check_fails contains b "b c"
    check_fails contains x
    check_ok contains "" a ""
}

test_c08_indices() {
    SPARSE=([2]=a [5]=b [9]=c)
    check_output "2 5 9" indices
    SPARSE=(x y)
    check_output "0 1" indices
}

test_c09_reverse_args() {
    check_output $'c\nb d\na' reverse_args a "b d" c
    check_output "" reverse_args
}

test_c10_index_of() {
    check_output "1" index_of b a b c b
    check_output "-1" index_of z a b
    check_output "0" index_of "x y" "x y"
}

test_c11_middle() {
    check_output $'b\nc d' middle a b "c d" e
    check_output "" middle a b
    check_output "" middle
}

test_c12_first_n() {
    check_output $'a\nb c' first_n 2 a "b c" d
    check_output $'a\nb' first_n 5 a b
    check_output "" first_n 0 a b
}

test_c13_remove_index() {
    LIST=(a b c)
    remove_index 1
    check_eq "a c" "${LIST[*]}" "the elements"
    check_eq "0 2" "${!LIST[*]}" "the indices"
}

test_c14_compact() {
    LIST=(a "" "b c" "" d)
    compact
    check_eq "3" "${#LIST[@]}" "the number of elements"
    check_eq "b c" "${LIST[1]}" "element 1"
    check_eq "0 1 2" "${!LIST[*]}" "the indices"
    LIST=("" "")
    compact
    check_eq "0" "${#LIST[@]}" "the number of elements when all were empty"
}

test_c15_read_lines() {
    read_lines <<<$'one\n  two words\nthree'
    check_eq "3" "${#LINES[@]}" "the number of lines"
    check_eq "  two words" "${LINES[1]}" "line 2"
    read_lines </dev/null
    check_eq "0" "${#LINES[@]}" "the number of lines of empty input"
}

test_c16_count_lines() {
    check_output "3" count_lines <<<$'a\n\nc'
    check_output "0" count_lines </dev/null
}

test_c17_longest() {
    check_output "banana" longest fig banana kiwi
    check_output "ab" longest ab cd e
    check_output "a b c" longest "a b c" abcd
}

test_c18_sum_of() {
    nums=(1 2 3)
    check_output "6" sum_of nums
    empty=()
    check_output "0" sum_of empty
}

test_c19_append_to() {
    shopping=(milk)
    append_to shopping "brown bread"
    check_eq "2" "${#shopping[@]}" "the number of elements"
    check_eq "brown bread" "${shopping[1]}" "the new element"
}

test_c20_capital_of() {
    check_output "Tokyo" capital_of Japan
    check_output "Wellington" capital_of "New Zealand"
    check_output "unknown" capital_of Spain
}

test_c21_has_key() {
    declare -A AGES=([ada]=36 ["al t"]=41 [nobody]="")
    check_ok has_key AGES ada
    check_ok has_key AGES "al t"
    check_ok has_key AGES nobody
    check_fails has_key AGES bob
}

test_c22_unique() {
    check_output $'b\na\nc d' unique b a b "c d" a
    check_output "" unique
}

test_c23_config_size() {
    declare -A CONFIG=([host]=localhost [port]=80)
    check_output "2" config_size
    declare -A CONFIG=()
    check_output "0" config_size
}

test_c24_print_config() {
    declare -A CONFIG=([port]=80 [host]=localhost [motd]="hello there")
    check_output $'host=localhost\nmotd=hello there\nport=80' print_config
}

test_c25_count_words() {
    check_output $'a 2\nb 1' count_words a b a
    check_output $'x y 2\nz 1' count_words z "x y" "x y"
}

test_c26_sort_numbers() {
    sort_numbers 10 9 100 1
    check_eq "1 9 10 100" "${SORTED[*]}" "the sorted array"
    sort_numbers 5
    check_eq "5" "${SORTED[*]}" "a single number"
}

test_c27_sort_names() {
    NAMES=(bob "Ada Lovelace" carol "Alan Turing")
    sort_names
    check_eq "4" "${#NAMES[@]}" "the number of elements"
    check_eq "Ada Lovelace|Alan Turing|bob|carol" "${NAMES[0]}|${NAMES[1]}|${NAMES[2]}|${NAMES[3]}" "the sorted array"
}
