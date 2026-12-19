# Tests for quiz 13. Run them with ./quiz 13 (no need to read this file).

test_c01_count_args() {
    check_output "3" count_args a "b c" d
    check_output "0" count_args
    check_output "1" count_args ""
}

test_c02_last_arg() {
    check_output "b c" last_arg a "b c"
    check_output "-n" last_arg x -n
    check_output "" last_arg
}

test_c03_bracketed() {
    check_output "[a] [b c]" bracketed a "b c"
    check_output "[]" bracketed ""
    check_output "" bracketed
}

test_c04_every_other() {
    check_output $'a\nc\ne' every_other a b c d e
    check_output $'a\nc' every_other a b c d
    check_output "" every_other
}

test_c05_pairs() {
    check_output $'name=Ada\ncity=new york' pairs name Ada city "new york"
    check_status 2 pairs a b c
    check_stderr "error: odd number of arguments" pairs a
    check_output "" pairs a
    check_output "" pairs
}

test_c06_flags() {
    check_output $'a=yes b=no c=yes\nx\ny' flags -c -a x y
    check_output $'a=yes b=yes c=no\nfile' flags -ab file
    check_output "a=no b=no c=no" flags
    check_status 2 flags -z
    check_status 2 flags -z
    check_output $'a=no b=yes c=no\nx\n-a' flags -b x -a
}

test_c07_head_args() {
    check_output $'5\na\nb c' head_args -n 5 a "b c"
    check_output $'10\nx' head_args x
    check_output "3" head_args -n3
    check_status 2 head_args -n abc
    check_stderr "error: -n needs a number" head_args -n abc
    check_stderr "error: -n needs a number" head_args -n
    check_stderr "error: unknown option -q" head_args -q file
    check_status 2 head_args -q
}

test_c08_long_opts() {
    check_output $'name=Ada verbose=yes\nfile' long_opts --verbose --name Ada file
    check_output $'name=Grace Hopper verbose=no\na\nb' long_opts a --name="Grace Hopper" b
    check_output $'name=none verbose=no\n--verbose\nx' long_opts -- --verbose x
    check_status 2 long_opts --name
    check_stderr "error: --name needs a value" long_opts x --name
    check_stderr "error: unknown option: --colour" long_opts --colour red
    check_status 2 long_opts --colour red
}

test_c09_split_dashes() {
    check_output $'before: a b\nafter: c -d' split_dashes a b -- c -d
    check_output $'before: a b\nafter: ' split_dashes a b
    check_output $'before: \nafter: x -- y' split_dashes -- x -- y
}

test_c10_copy() {
    check_output "copying a to b c" copy a "b c"
    check_output "usage: copy SRC DEST" copy --help
    check_status 0 copy -h
    check_status 2 copy a
    check_stderr "usage: copy SRC DEST" copy a b c
    check_output "" copy
}

test_c11_count_input_lines() {
    printf 'a\nb\n' >"one file.txt"
    printf 'c\n' >two.txt
    check_output "3" count_input_lines "one file.txt" two.txt
    check_output "4" count_input_lines <<<$'1\n2\n3\n4'
    check_output "0" count_input_lines </dev/null
}

test_c12_longest_line() {
    printf 'short\na much longer line\nmid size\n' >"my file.txt"
    printf 'tiny\n' >other.txt
    check_output "a much longer line" longest_line other.txt "my file.txt"
    check_output "abc" longest_line <<<$'ab\nabc\nxyz'
}

test_c13_folder_of() {
    local here=$PWD
    mkdir -p "a b/c"
    touch "a b/c/script.sh" top.sh
    check_output "$here/a b/c" folder_of "a b/c/script.sh"
    check_output "$here" folder_of top.sh
    check_output "$here/a b" folder_of "$here/a b/c"
    folder_of top.sh >/dev/null
    check_eq "$here" "$PWD" "the current folder after folder_of"
}

test_c14_notes() {
    check_output "added: buy milk" notes add buy milk
    check_output "usage: notes add TEXT... | notes help" notes help
    check_status 2 notes
    check_stderr "usage: notes add TEXT... | notes help" notes
    check_stderr "error: add needs text" notes add
    check_status 2 notes add
    check_stderr "error: unknown command: remove" notes remove x
    check_status 2 notes remove x
}

test_c15_get_setting() {
    printf '# colors\ncolor=blue\nsize=big\n' >app.conf
    check_output "blue" get_setting app.conf color none
    check_output "none" get_setting app.conf shape none
    check_output "small" get_setting missing.conf size small
    APP_COLOR=red check_output "red" get_setting app.conf color none
    APP_SHAPE=round check_output "round" get_setting missing.conf shape none
}
