# Tests for quiz 15. Run them with ./quiz 15 (no need to read this file).

# The time now, in milliseconds.
_now_ms() {
    local t=${EPOCHREALTIME//[!0-9]/}
    echo $((10#$t / 1000))
}

test_c01_last_status() {
    check_output "status 1" last_status false
    check_output "status 0" last_status true
    check_output "status 7" last_status bash -c "sleep 0.1; exit 7"
}

test_c02_count_failures() {
    check_output "2" count_failures true false "sleep 0.2; exit 3" "sleep 0.1"
    check_output "0" count_failures true "sleep 0.1"
    check_output "0" count_failures
}

test_c03_is_running() {
    check_ok is_running "$$"
    sleep 2 &
    local pid=$!
    check_ok is_running "$pid"
    kill "$pid"
    wait "$pid" 2>/dev/null
    check_fails is_running "$pid"
    check_output "" is_running "$pid"
}

test_c04_status_after() {
    check_output "143" status_after TERM
    check_output "137" status_after KILL
    check_output "129" status_after HUP
    check_stderr "" status_after KILL
}

test_c05_time_limit() {
    local start=$(_now_ms)
    check_status 124 time_limit 0.3 sleep 3
    check_status 0 time_limit 2 true
    check_status 3 time_limit 2 bash -c "exit 3"
    local took=$(($(_now_ms) - start))
    check_eq "yes" "$( ((took < 2500)) && echo yes || echo "no, ${took} ms")" \
        "finished quickly (a quick command must not wait out the time limit)"
}

test_c06_guarded() {
    guarded &
    local pid=$! i status
    for ((i = 0; i < 40; i++)); do
        [[ -e ready.txt ]] && break
        kill -0 "$pid" 2>/dev/null || break
        sleep 0.05
    done
    kill -TERM "$pid" 2>/dev/null
    wait "$pid"
    status=$?
    check_eq "143" "$status" "the exit status after TERM"
    check_file cleanup.txt "cleaned up"
}

test_c07_list_in() {
    mkdir "my dir" empty
    touch "my dir/a b" "my dir/c"
    check_output $'a b\nc' list_in "my dir"
    check_output "" list_in empty
    local before=$PWD
    list_in "my dir" >/dev/null
    check_eq "$before" "$PWD" "the current folder after list_in"
}

test_c08_count_errors() {
    printf 'ok\nerror: one\nerror: two\n' >"log one"
    printf 'fine\nan error here\n' >"log two"
    count_errors "log one" "log two"
    check_var MATCHES 3
    count_errors "log two"
    check_var MATCHES 1
    printf 'all good\n' >clean
    count_errors clean
    check_var MATCHES 0
}

test_c09_upper_all() {
    echo "hello there" >"a b.txt"
    echo "x" >c
    printf 'one\ntwo\n' >d
    upper_all "a b.txt" c d
    check_file "a b.txt.upper" "HELLO THERE"
    check_file c.upper "X"
    check_file d.upper $'ONE\nTWO'
    check_file "a b.txt" "hello there"
}

test_c10_run_limited() {
    check_output $'a\nb\nc' run_limited 2 "sleep 0.2; echo c" "echo b" "sleep 0.1; echo a"
    local start=$(_now_ms) took
    run_limited 2 "sleep 0.4" "sleep 0.4" "sleep 0.4" "sleep 0.4" >/dev/null
    took=$(($(_now_ms) - start))
    check_eq "yes" "$( ((took >= 750)) && echo yes || echo "no, ${took} ms")" \
        "4 jobs of 0.4s, 2 at a time, take at least 0.8s"
    start=$(_now_ms)
    run_limited 4 "sleep 0.4" "sleep 0.4" "sleep 0.4" "sleep 0.4" >/dev/null
    took=$(($(_now_ms) - start))
    check_eq "yes" "$( ((took < 1200)) && echo yes || echo "no, ${took} ms")" \
        "4 jobs of 0.4s, 4 at a time, run together"
}

test_c11_log_to() {
    echo "old line" >"my log"
    log_to "my log" bash -c "echo out; echo err >&2"
    check_file "my log" $'old line\nout\nerr'
    check_output "" log_to "my log" echo more
    check_file "my log" $'old line\nout\nerr\nmore'
}

test_c12_first_two() {
    printf 'a\nb c\nd\n' >"my file"
    check_output "a+b c" first_two "my file"
    printf '  x\ny\n' >other
    check_output "  x+y" first_two other
}
