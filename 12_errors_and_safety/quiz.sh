# Quiz 12: Errors and safety (lessons 126-136)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 12
# Check just one challenge, such as number 3: ./quiz 12 3
# Worked answers: quiz_answers.sh, next to this file
#
# Some challenges say that they are "called with set -e on" (or set -u): the
# tests run them in a subshell with that option set, as a strict script
# would. Where a challenge says "exit", the tests run it in a subshell too,
# so exit is safe there. Elsewhere, use return.

# 1. Greet one person: for greet Ada, print "hello, Ada". Unless there is
# exactly one argument, print "usage: greet NAME" to stderr and return 2.
# (Lesson 126)
greet() {
    todo
}

# 2. $1 is an exit status. Print what it usually means: 0 "success",
# 2 "usage", 126 "cannot run", 127 "not found", 129 to 255 "signal N" where
# N is the signal number (130 gives "signal 2"), and anything else "failure".
# (Lesson 126)
classify_status() {
    todo
}

# 3. Each argument is the name of a command to run with no arguments. Run
# them in order, and stop at the first that fails: print "failed: NAME" and
# return its status. If all succeed, print "all ok". (Lesson 127)
first_failure() {
    todo
}

# 4. Called with set -e on. Print how many of the arguments (whole numbers)
# are greater than 10. Careful: ((count++)) fails when count is 0.
# (Lesson 128)
count_big() {
    todo
}

# 5. Called with set -e on. The file $1 holds lines like key=value. Print the
# value on the line that starts with port= . If the file cannot be read, or
# has no such line, print "error: no port in FILE" (FILE is $1) to stderr,
# and nothing else, and return 1. Remember what `local x=$(...)` does to the
# status. (Lesson 128)
get_port() {
    todo
}

# 6. Called with set -u on. Print "hello, NAME" for the name in $1, or
# "hello, stranger" when there is no argument. (Lesson 129)
greet_strict() {
    todo
}

# 7. Succeed if the variable named $1 is set, even to an empty string; fail
# if it is not set at all. (Lesson 129)
is_set() {
    todo
}

# 8. Print the file $1 in capital letters, using `cat "$1" | tr a-z A-Z`.
# Fail (any status but 0) if the file cannot be read. (Lesson 130)
upper_file() {
    todo
}

# 9. Make a new temporary folder, and run the command "$@" inside it. Then
# delete the folder, however the command ends, and finish with the command's
# status. The caller's current folder must not change. (Lesson 131)
with_temp_dir() {
    todo
}

# 10. Run the command "$@" with set -e on, in a subshell. If any command
# fails, even one inside a function, print "failed: " and that command to
# stderr ("failed: false"), and finish with its status. (Lesson 132)
report_failure() {
    todo
}

# 11. Run the command "$@" with tracing on, for that command only. The trace
# on stderr must be just one line, such as: + echo hi (Lesson 133)
traced() {
    todo
}

# 12. The same, but each trace line starts with "> " instead of "+ ".
# (Lesson 133)
traced_arrow() {
    todo
}

# 13. Print "error: " and the arguments to stderr, then exit with status 1.
# If the first argument is a number, exit with that status instead, and do
# not print it: die 3 no config  prints "error: no config" (Lesson 134)
die() {
    todo
}

# 14. Change into the folder $1. If that fails, print only "error: cannot
# enter FOLDER" to stderr and exit with status 1. You can use your die.
# (Lesson 134)
checked_cd() {
    todo
}

# 15. Succeed if every argument names a command that exists. For each one
# that does not, print "missing: NAME" to stderr, then fail. (Lesson 135)
have_all() {
    todo
}

# 16. Print the first argument that names a command that exists, and
# succeed. If none does, print nothing and fail. (Lesson 135)
pick_tool() {
    todo
}
