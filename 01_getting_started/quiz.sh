# Quiz 1: Getting started (lessons 001-008)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 1
# Check just one challenge, such as number 3: ./quiz 1 3
# Worked answers: quiz_answers.sh, next to this file
#
# A few challenges use $1, $2 and "$@": inside a function, $1 is its first
# argument, $2 the second, and "$@" all of them. Section 7 covers this in full.

# 1. Print: Hello, world (Lesson 001)
hello() {
    todo
}

# 2. Print "first" and "second" on two lines, with two commands. (Lesson 001)
two_lines() {
    todo
}

# 3. Print the same two lines with a single printf. (Lesson 004)
two_lines_one_command() {
    todo
}

# 4. Print a, three spaces, then b. (Lesson 001)
spaced() {
    todo
}

# 5. Print: ready, with no newline after it. (Lesson 006)
no_newline() {
    todo
}

# 6. Print this text exactly: $HOME is a variable (Lesson 004)
literal_dollar() {
    todo
}

# 7. Print this text exactly: She said "hi" (Lesson 001)
quotes() {
    todo
}

# 8. Print "name", a tab, then "age". (Lesson 004)
tab_separated() {
    todo
}

# 9. Greet the person named in $1. For Ada, print: Hello, Ada! (Lesson 004)
greet() {
    todo
}

# 10. Print $1 left-aligned in 6 columns, then a |. For ab: "ab    |"
# (Lesson 005)
pad_right() {
    todo
}

# 11. Print $1 right-aligned in 6 columns, then a |. For ab: "    ab|"
# (Lesson 005)
pad_left() {
    todo
}

# 12. Print the number $1 with zeros in front, 3 digits wide. 7 gives 007.
# (Lesson 005)
zero_pad() {
    todo
}

# 13. Print the number $1 with two decimal places. 3.14159 gives 3.14.
# (Lesson 005)
two_decimals() {
    todo
}

# 14. Print the number $1 in hexadecimal. 255 gives ff. (Lesson 005)
hex() {
    todo
}

# 15. Print the number $1 followed by a percent sign. 50 gives 50%. (Lesson 005)
percent() {
    todo
}

# 16. Print the price $1 with a dollar sign and two decimal places. 5 gives
# $5.00. (Lesson 005)
price() {
    todo
}

# 17. Print a table row: the name $1 left-aligned in 8 columns, then the
# score $2 right-aligned in 4. For ada 97: "ada       97" (Lesson 005)
table_row() {
    todo
}

# 18. Print every argument on its own line, with one printf. (Lesson 004)
one_per_line() {
    todo
}

# 19. Print every argument as a list item: "- " then the argument, one per
# line. Careful: the format itself starts with a dash. (Lesson 004)
bullet_list() {
    todo
}

# 20. Print the two characters -n on a line of their own. (Lesson 006)
dash_n() {
    todo
}

# 21. Print this text exactly: C:\temp\new (Lesson 006)
backslashes() {
    todo
}

# 22. Print $1 exactly as it is, whatever it contains, then a newline.
# (Lesson 006)
print_exactly() {
    todo
}

# 23. Print "oops" on stderr, and nothing on stdout. (Lesson 007)
complain() {
    todo
}

# 24. Print "result" on stdout and "log" on stderr. (Lesson 007)
both_streams() {
    todo
}

# 25. Finish with a failing exit status (any but 0), printing nothing.
# (Lesson 008)
fail_quietly() {
    todo
}

# 26. Run `false`, then print the exit status it finished with. (Lesson 008)
status_of_false() {
    todo
}

# 27. Run `false`, then print: status was 1 - using $? to get the 1.
# (Lesson 008)
report_status() {
    todo
}
