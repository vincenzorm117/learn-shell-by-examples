# Worked answers for quiz 15: Processes and jobs
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# Some challenges take commands as strings, such as "sleep 0.1; exit 3". Run
# one with: bash -c "$cmd"

# 1. Run the command "$@" in the background, wait for it, and print
# "status N" with its exit status. last_status false prints: status 1
# (Lesson 157)
last_status() {
    "$@" &
    wait "$!"
    echo "status $?"
}

# 2. Each argument is a command string. Run them all at the same time, wait
# for all of them, then print how many failed. (Lesson 158)
count_failures() {
    local pids=() cmd pid failed=0
    for cmd in "$@"; do
        bash -c "$cmd" &
        pids+=("$!")
    done
    for pid in "${pids[@]}"; do
        wait "$pid" || ((failed++))
    done
    echo "$failed"
}

# 3. Succeed if a process with the pid $1 exists, fail if not. Print
# nothing. (Lesson 159)
is_running() {
    kill -0 "$1" 2>/dev/null
}

# 4. Start `sleep 5` in the background, send it the signal named in $1 (such
# as TERM or KILL), wait for it, and print its exit status. Print nothing
# else, not even on stderr. (Lesson 159)
status_after() {
    sleep 5 &
    local pid=$!
    kill -s "$1" "$pid"
    wait "$pid" 2>/dev/null
    echo "$?"
}

# 5. A small timeout: run "${@:2}" in the background. If it is still running
# after $1 seconds, kill it and return 124. Otherwise return its own exit
# status. Do not make a quick command wait the full time.
# (Lesson 159)
time_limit() {
    local seconds=$1 pid watcher status
    shift
    "$@" &
    pid=$!
    (sleep "$seconds" && kill "$pid" 2>/dev/null) &
    watcher=$!
    wait "$pid"
    status=$?
    # If the watcher is still sleeping, stop it: the command beat the clock.
    # If it already finished, it killed the command, and wait gives its 0.
    kill "$watcher" 2>/dev/null
    if wait "$watcher" 2>/dev/null; then
        return 124
    fi
    return "$status"
}

# 6. This function is started in the background, then stopped with TERM.
# Set a trap so that on TERM it writes "cleaned up" to the file cleanup.txt
# and exits with status 143. Then create the file ready.txt (the test waits
# for it), and wait up to 3 seconds in a way the trap can interrupt.
# (Lesson 160)
guarded() {
    trap 'echo "cleaned up" >cleanup.txt; kill "$sleeper" 2>/dev/null; exit 143' TERM
    : >ready.txt
    sleep 3 &
    sleeper=$!
    wait "$sleeper"
}

# 7. Print the names of the entries in folder $1, one per line, in glob
# order, without changing the caller's current folder. (Lesson 161)
list_in() {
    (
        cd -- "$1" || exit 1
        for f in *; do
            [[ -e $f ]] && echo "$f"
        done
    )
}

# 8. Set the global variable MATCHES to the number of lines in the files
# "$@" that contain the word "error", using grep and a while read loop.
# Careful: a pipe into the loop would lose the count. (Lesson 162)
count_errors() {
    MATCHES=0
    local line
    while IFS= read -r line; do
        ((MATCHES++))
    done < <(grep -h error -- "$@")
}

# 9. For every file named in "$@", in parallel with xargs -P, write its
# contents in upper case to a new file with .upper added to its name. Names
# may contain spaces. (Lesson 163)
upper_all() {
    printf '%s\0' "$@" |
        xargs -0 -P 4 -n 1 bash -c 'tr a-z A-Z <"$1" >"$1.upper"' _
}

# 10. Run the command strings "${@:2}" with at most $1 of them running at
# once. Wait for them all, then print their output sorted. (Lesson 164)
run_limited() {
    local limit=$1 cmd
    shift
    {
        for cmd in "$@"; do
            while (($(jobs -pr | wc -l) >= limit)); do
                wait -n
            done
            bash -c "$cmd" &
        done
        wait
    } | sort
}

# 11. Run the command "${@:2}" with both its stdout and its stderr added to
# the end of the file $1. Use exec inside a subshell. (Lesson 165)
log_to() {
    (
        exec >>"$1" 2>&1
        shift
        "$@"
    )
}

# 12. Open the file $1 on file descriptor 3, read its first two lines from
# fd 3, close it, and print the two lines joined by a +. A file with lines
# "a" and "b c" gives: a+b c (Lesson 165)
first_two() {
    local one two
    exec 3<"$1"
    IFS= read -r one <&3
    IFS= read -r two <&3
    exec 3<&-
    echo "$one+$two"
}
