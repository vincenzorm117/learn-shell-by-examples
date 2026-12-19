# Tests for quiz 19. Run them with ./quiz 19 (no need to read this file).

test_c01_parse_csv_line() {
    check_output $'[a]\n[b, c]\n[say "hi"]\n[]' parse_csv_line 'a,"b, c","say ""hi""",'
    check_output $'[one]\n[two]\n[three]' parse_csv_line 'one,two,three'
    check_output $'[]' parse_csv_line ''
    check_output $'[ spaced ]\n[]\n[""]' parse_csv_line '" spaced ",,""""""'
}

test_c02_greet_cli() {
    check_output "Hello, Ada!" greet_cli Ada
    check_output $'HI, GRACE HOPPER!\nHI, GRACE HOPPER!' greet_cli -u -n 2 -g Hi "Grace Hopper"
    check_output "Good morning, Bob!" greet_cli -g "Good morning" Bob
    local usage="usage: greet_cli [-u] [-n count] [-g greeting] name"
    check_stderr "$usage" greet_cli -x Ada
    check_status 2 greet_cli -x Ada
    check_stderr "$usage" greet_cli -u
    check_stderr "$usage" greet_cli Ada Bob
    check_stderr "greet_cli: -n needs a number" greet_cli -n zero Ada
    check_status 2 greet_cli -n 0 Ada
    check_output "" greet_cli -n 0 Ada
    # Called twice in the same shell: OPTIND must start again.
    check_output $'HELLO, A!\nHELLO, B!' _twice
}

_twice() {
    greet_cli -u A
    greet_cli -u B
}

test_c03_top_words() {
    check_output $'3 the\n2 cat\n1 a' top_words <<<"The cat saw the cat. THE END, a dog"
    check_output $'2 it\n1 s' top_words 2 <<<"It's it"
    check_output "" top_words <<<""
    check_output $'1 a\n1 b\n1 c\n1 d' top_words 10 <<<"d c b a"
}

test_c04_rotate_backups() {
    echo v3 >data.txt
    echo v2 >data.txt.1
    echo v1 >data.txt.2
    echo v0 >data.txt.3
    check_ok rotate_backups data.txt 3
    check_file data.txt "v3"
    check_file data.txt.1 "v3"
    check_file data.txt.2 "v2"
    check_file data.txt.3 "v1"
    check_no_file data.txt.4

    echo "first" >"my notes"
    check_ok rotate_backups "my notes" 2
    check_file "my notes.1" "first"
    check_no_file "my notes.2"

    check_status 1 rotate_backups missing.txt 3
    check_stderr "rotate_backups: no such file: missing.txt" rotate_backups missing.txt 3
    check_no_file missing.txt.1
}

test_c05_read_config() {
    printf '%s\n' "# settings" "" "name = demo app" "  # port = 1" \
        "port=8080" "url = http://x/?a=b " "name=final" >app.conf
    check_output "final" read_config app.conf name
    check_output "8080" read_config app.conf port
    check_output "http://x/?a=b" read_config app.conf url
    check_status 1 read_config app.conf missing
    check_output "" read_config app.conf missing
    check_status 2 read_config no_such.conf name
    printf 'last = no newline' >tail.conf
    check_output "no newline" read_config tail.conf last
}

# Fails until it has been called $1 times, counting in a file.
_flaky() {
    local calls=0
    [[ -f calls ]] && calls=$(<calls)
    calls=$((calls + 1))
    echo "$calls" >calls
    ((calls >= $1))
}

test_c06_retry() {
    check_status 0 retry 3 true
    check_stderr "" retry 3 true
    check_stderr $'attempt 1 failed\nattempt 2 failed' retry 5 _flaky 3
    rm -f calls
    check_status 0 retry 5 _flaky 3
    rm -f calls
    check_status 1 retry 2 _flaky 3
    check_stderr $'attempt 1 failed\nattempt 2 failed\nattempt 3 failed' retry 3 sh -c 'exit 7'
    check_status 7 retry 3 sh -c 'exit 7'
}

test_c07_organize_here() {
    touch notes.txt photo.JPG "my song.mp3" makefile .hidden
    mkdir docs
    check_output $'makefile -> other/\nmy song.mp3 -> mp3/\nnotes.txt -> txt/\nphoto.JPG -> jpg/' organize_here
    check_file other/makefile ""
    check_file "mp3/my song.mp3" ""
    check_file jpg/photo.JPG ""
    check_no_file notes.txt
    check_file .hidden ""
    check_no_file docs/docs

    touch notes.txt
    check_stderr "skip: notes.txt" organize_here
    check_file notes.txt ""
}
