# Quiz 16: Debugging and testing (lessons 166-170)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 16
# Check just one challenge, such as number 3: ./quiz 16 3
# Worked answers: quiz_answers.sh, next to this file

# 1. Succeed if the bash script in the file $1 has no syntax errors, and fail
# if it has any. Never run the script. Print nothing, not even the error.
# (Lesson 166)
syntax_ok() {
    todo
}

# 2. Run the command "$@" with tracing on for that command only, using the
# trace prefix "> ". `trace echo hi` prints hi on stdout and exactly one
# line on stderr: > echo hi
# (Inside $( ), bash repeats the first character of PS4, so the quiz may see
# ">> echo hi". The test accepts that.) (Lesson 167)
trace() {
    todo
}

# 3. Print "debug: " and then all the arguments on stderr, but only when the
# variable DEBUG is set to 1. Otherwise print nothing. Always return 0.
# (Lesson 167)
debug() {
    todo
}

# 4. assert_eq EXPECTED ACTUAL MESSAGE: if the two are equal, print nothing
# and return 0. If not, print on stderr:
#   FAIL: MESSAGE: expected [EXPECTED], got [ACTUAL]
# and return 1. (Lesson 169)
assert_eq() {
    todo
}

# 5. assert_status N COMMAND...: run the command, hiding its output. If its
# exit status is N, return 0 quietly. If not, print on stderr:
#   FAIL: COMMAND...: expected status N, got M
# and return 1. (Lesson 169)
assert_status() {
    todo
}

# 6. run_tests NAME...: each argument names a test function. Run each one.
# Print "ok NAME" if it returned 0 and "FAIL NAME" if not, then a last line
# "P passed, F failed". Return 1 if any test failed. (Lesson 169)
run_tests() {
    todo
}

# 7. Print the name of the function that called this one. If a function
# named load calls who_called_me, it prints: load (Lesson 170)
who_called_me() {
    todo
}

# 8. Print the names of the $1 functions above this one on the call stack,
# nearest first, one per line. If a calls b and b calls callers 2, it prints
# b, then a. (Lesson 170)
callers() {
    todo
}
