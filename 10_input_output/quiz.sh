# Quiz 10: Input and output (lessons 098-110)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 10
# Check just one challenge, such as number 3: ./quiz 10 3
# Worked answers: quiz_answers.sh, next to this file
#
# Some challenges run "the command given as arguments": run it with "$@". The
# tests use a small command that prints "out" on stdout and "err" on stderr.
# Files named in a challenge go in the current folder.

# 1. Write $1 as a line (with a newline) to the file named $2, replacing
# whatever the file held. Print nothing. (Lesson 098)
save_text() {
    todo
}

# 2. Add $2 as a new line at the end of the file named $1. (Lesson 098)
append_line() {
    todo
}

# 3. Print the file named $1 in upper case, using tr, which only reads stdin:
# tr '[:lower:]' '[:upper:]' (Lesson 098)
shout_file() {
    todo
}

# 4. Print the number of lines in the file named $1: only the number, with no
# spaces around it (some versions of wc add spaces). (Lesson 098)
line_count() {
    todo
}

# 5. Run the command given as arguments, hiding its error messages. Its
# normal output still appears. (Lesson 099)
hide_errors() {
    todo
}

# 6. Run the command given as arguments, appending its stderr to the file
# errors.txt. Its stdout still appears. (Lesson 099)
errors_to_file() {
    todo
}

# 7. Run the command given as arguments with no output at all, but finish
# with the same exit status as the command. (Lesson 100)
silent() {
    todo
}

# 8. Run the command given as arguments, sending both its stdout and its
# stderr into the file log.txt (replacing it). (Lesson 100)
log_both() {
    todo
}

# 9. Run the command given as arguments. Throw its stdout away, and print its
# stderr on stdout instead. (Lesson 100)
errors_only() {
    todo
}

# 10. Write the file config.ini with a here-document. It holds these three
# lines, with the name $1 on the second:
#   [user]
#   name = Ada
#   shell = bash
# (Lesson 101)
make_config() {
    todo
}

# 11. Print these two lines exactly as they are, with a here-document:
#   Hello, $USER!
#   Today is $(date).
# (Lesson 102)
print_template() {
    todo
}

# 12. Print the first word of $1, using read and a here-string. "  hello
# world" gives hello, and an empty $1 an empty line. (Lesson 103)
first_word() {
    todo
}

# 13. Read one line from stdin and print "Hello, LINE!", keeping the line
# exactly as typed, spaces and backslashes included. (Lesson 104)
greet_input() {
    todo
}

# 14. Read one character from stdin and print it. "yes" gives y. (Lesson 104)
first_key() {
    todo
}

# 15. Print every line of stdin as "N: line", numbering from 1. Keep spaces
# and backslashes, and do not lose a last line that has no newline.
# (Lesson 105)
number_lines() {
    todo
}

# 16. Print the longest line of the file named $1, exactly as it is. If
# several are the longest, print the first of them. (Lesson 105)
longest_line() {
    todo
}

# 17. Write $1 as a line to file descriptor 3. The caller has opened it.
# (Lesson 106)
log_to_fd3() {
    todo
}

# 18. Print the lines of the files $1 and $2 side by side as "left:right",
# stopping when either file runs out of lines. (Lesson 106)
pair_lines() {
    todo
}

# 19. Copy stdin both to stdout and to the file named $1. (Lesson 107)
save_and_show() {
    todo
}

# 20. Succeed if the files $1 and $2 hold the same lines, in any order, and
# fail otherwise. Print nothing. (Lesson 108)
same_lines() {
    todo
}

# 21. Print the lines that appear in both files $1 and $2, in sorted order.
# (Lesson 108)
common_lines() {
    todo
}

# 22. Write the file report.txt with one redirection for all of it: the line
# "Report", then "count: N" with N the number of arguments, then each
# argument on its own line. (Lesson 110)
write_report() {
    todo
}
