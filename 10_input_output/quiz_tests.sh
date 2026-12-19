# Tests for quiz 10. Run them with ./quiz 10 (no need to read this file).

# Prints "out" on stdout and "err" on stderr, then exits with status $1 (or 0).
noisy() {
    echo "out"
    echo "err" >&2
    return "${1:-0}"
}

test_c01_save_text() {
    save_text "hello world" out.txt
    check_file out.txt "hello world"
    save_text "second" out.txt
    check_file out.txt "second"
    save_text "x" "my file.txt"
    check_file "my file.txt" "x"
}

test_c02_append_line() {
    append_line list.txt one
    append_line list.txt "two words"
    check_file list.txt $'one\ntwo words'
}

test_c03_shout_file() {
    printf 'hello\nWorld 2\n' >in.txt
    check_output $'HELLO\nWORLD 2' shout_file in.txt
    : >"empty file"
    check_output "" shout_file "empty file"
}

test_c04_line_count() {
    printf 'a\nb\nc\n' >three.txt
    check_output "3" line_count three.txt
    : >empty.txt
    check_output "0" line_count empty.txt
}

test_c05_hide_errors() {
    check_output "out" hide_errors noisy
    check_stderr "" hide_errors noisy
    check_status 2 hide_errors noisy 2
}

test_c06_errors_to_file() {
    check_output "out" errors_to_file noisy
    check_file errors.txt "err"
    check_stderr "" errors_to_file noisy
    check_file errors.txt $'err\nerr'
}

test_c07_silent() {
    check_output "" silent noisy
    check_stderr "" silent noisy
    check_status 3 silent noisy 3
    check_ok silent noisy
}

test_c08_log_both() {
    check_output "" log_both noisy
    check_file log.txt $'out\nerr'
    log_both echo again
    check_file log.txt "again"
}

test_c09_errors_only() {
    check_output "err" errors_only noisy
    check_stderr "" errors_only noisy
    check_output "" errors_only echo hi
}

test_c10_make_config() {
    make_config Ada
    check_file config.ini $'[user]\nname = Ada\nshell = bash'
    make_config "Grace Hopper"
    check_file config.ini $'[user]\nname = Grace Hopper\nshell = bash'
}

test_c11_print_template() {
    check_output $'Hello, $USER!\nToday is $(date).' print_template
}

test_c12_first_word() {
    check_output "hello" first_word "  hello world"
    check_output "one" first_word "one"
    check_output "" first_word ""
}

test_c13_greet_input() {
    check_output "Hello, Ada!" greet_input <<<"Ada"
    check_output 'Hello,   C:\temp  !' greet_input <<<'  C:\temp  '
    check_output "Hello, first!" greet_input <<<$'first\nsecond'
}

test_c14_first_key() {
    check_output "y" first_key <<<"yes"
    check_output "*" first_key <<<"*x"
}

test_c15_number_lines() {
    check_output $'1: a\n2:   b\\c' number_lines <<<$'a\n  b\\c'
    printf 'one\ntwo' >no_newline.txt
    check_output $'1: one\n2: two' number_lines <no_newline.txt
    check_output "" number_lines </dev/null
}

test_c16_longest_line() {
    printf 'short\n  much longer  \nmid\n' >a.txt
    check_output "  much longer  " longest_line a.txt
    printf 'ab\ncd\nlast one' >b.txt
    check_output "last one" longest_line b.txt
}

test_c17_log_to_fd3() {
    log_to_fd3 "hello there" 3>log.txt
    check_file log.txt "hello there"
    { log_to_fd3 a; log_to_fd3 b; } 3>log.txt
    check_file log.txt $'a\nb'
}

test_c18_pair_lines() {
    printf '%s\n' ada bob "carol ann" >names.txt
    printf '%s\n' 36 41 29 >ages.txt
    check_output $'ada:36\nbob:41\ncarol ann:29' pair_lines names.txt ages.txt
    printf '%s\n' x >one.txt
    check_output "x:ada" pair_lines one.txt names.txt
}

test_c19_save_and_show() {
    check_output $'a\nb c' save_and_show copy.txt <<<$'a\nb c'
    check_file copy.txt $'a\nb c'
}

test_c20_same_lines() {
    printf '%s\n' a b c >x.txt
    printf '%s\n' c a b >y.txt
    printf '%s\n' a b >z.txt
    check_ok same_lines x.txt y.txt
    check_fails same_lines x.txt z.txt
    check_output "" same_lines x.txt z.txt
}

test_c21_common_lines() {
    printf '%s\n' pear apple fig >x.txt
    printf '%s\n' fig kiwi apple >y.txt
    check_output $'apple\nfig' common_lines x.txt y.txt
    printf '%s\n' plum >z.txt
    check_output "" common_lines x.txt z.txt
}

test_c22_write_report() {
    write_report a "b c"
    check_file report.txt $'Report\ncount: 2\na\nb c'
    write_report
    check_file report.txt $'Report\ncount: 0'
}
