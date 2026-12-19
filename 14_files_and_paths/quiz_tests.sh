# Tests for quiz 14. Run them with ./quiz 14 (no need to read this file).

# The type and permission bits of a path, as ls -l shows them.
_mode() { ls -ld "$1" | cut -c1-10; }

test_c01_file_name() {
    check_output "notes.txt" file_name /home/ada/notes.txt
    check_output "notes.txt" file_name notes.txt
    check_output "my file.txt" file_name "a b/my file.txt"
}

test_c02_extension() {
    check_output "gz" extension a.tar.gz
    check_output "" extension my.dir/Makefile
    check_output "txt" extension "my dir/two words.txt"
}

test_c03_strip_extension() {
    check_output "report.v2" strip_extension report.v2.txt
    check_output "my.dir/notes" strip_extension my.dir/notes
    check_output "a b/c d" strip_extension "a b/c d.md"
}

test_c04_count_txt() {
    check_output "0" count_txt
    touch a.txt "b c.txt" d.md
    check_output "2" count_txt
}

test_c05_hidden_names() {
    check_output "" hidden_names
    touch .bashrc visible "  not hidden"
    mkdir .config
    check_output $'.bashrc\n.config' hidden_names
}

test_c06_count_scripts() {
    check_output "0" count_scripts
    mkdir -p "src/my lib/deep"
    touch top.sh src/a.sh "src/my lib/b c.sh" "src/my lib/deep/d.sh" src/notes.txt
    check_output "4" count_scripts
}

test_c07_all_but() {
    touch keep.txt "old one.tmp" notes.md x.tmp
    check_output $'keep.txt\nnotes.md' all_but tmp
    check_output $'keep.txt\nold one.tmp\nx.tmp' all_but md
}

test_c08_is_whole_number() {
    check_ok is_whole_number 42
    check_ok is_whole_number -7
    check_ok is_whole_number +0
    check_fails is_whole_number 4.2
    check_fails is_whole_number ""
    check_fails is_whole_number -
    check_fails is_whole_number "1 2"
}

test_c09_size_of() {
    printf 'hello\n' >"my file"
    check_output "6" size_of "my file"
    : >empty
    check_output "0" size_of empty
}

test_c10_total_size() {
    check_output "0" total_size
    mkdir "a dir"
    printf 'abc' >"x y"
    printf '1234567' >"a dir/z"
    printf '12' >$'new\nline'
    check_output "12" total_size
}

test_c11_newest() {
    touch -t 202001010000 "old one"
    touch -t 202301010000 "new one"
    check_output "new one" newest "old one" "new one"
    check_output "new one" newest "new one" "old one"
    touch -t 202001010000 same
    check_output "same" newest same "old one"
}

test_c12_same_content() {
    printf 'a\nb\n' >"x 1"
    printf 'a\nb\n' >"x 2"
    printf 'a\nc\n' >"x 3"
    check_status 0 same_content "x 1" "x 2"
    check_status 1 same_content "x 1" "x 3"
    check_status 2 same_content "x 1" missing
    check_output "" same_content "x 1" "x 3"
}

test_c13_safe_move() {
    echo draft >"my draft"
    echo real >report
    check_stderr "exists: report" safe_move "my draft" report
    check_status 1 safe_move "my draft" report
    check_file report real
    check_file "my draft" draft
    check_ok safe_move "my draft" "final draft"
    check_no_file "my draft"
    check_file "final draft" draft
}

test_c14_write_atomically() {
    echo old >"my settings"
    write_atomically "my settings" <<<"size=10"
    check_file "my settings" "size=10"
    local files=(*)
    check_eq "1" "${#files[@]}" "the number of files in the folder afterwards"
}

test_c15_private_file() {
    private_file "my secret"
    check_file "my secret" ""
    check_eq "-rw-------" "$(_mode "my secret")" "the mode of the new file"
    (umask 000 && private_file other)
    check_eq "-rw-------" "$(_mode other)" "the mode with umask 000"
}

test_c16_executables() {
    check_output "" executables
    touch "a tool" plain run.sh
    chmod +x "a tool" run.sh
    mkdir folder
    check_output $'a tool\nrun.sh' executables
}
