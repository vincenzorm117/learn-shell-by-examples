# Worked answers for quiz 1: Getting started
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# A few challenges use $1, $2 and "$@": inside a function, $1 is its first
# argument, $2 the second, and "$@" all of them. Section 7 covers this in full.

# 1. Print: Hello, world (Lesson 001)
hello() {
    echo "Hello, world"
}

# 2. Print "first" and "second" on two lines, with two commands. (Lesson 001)
two_lines() {
    echo first
    echo second
}

# 3. Print the same two lines with a single printf. (Lesson 004)
two_lines_one_command() {
    printf "first\nsecond\n"
}

# 4. Print a, three spaces, then b. (Lesson 001)
spaced() {
    echo "a   b"
}

# 5. Print: ready, with no newline after it. (Lesson 006)
no_newline() {
    printf "ready"
}

# 6. Print this text exactly: $HOME is a variable (Lesson 004)
literal_dollar() {
    echo '$HOME is a variable'
}

# 7. Print this text exactly: She said "hi" (Lesson 001)
quotes() {
    echo 'She said "hi"'
}

# 8. Print "name", a tab, then "age". (Lesson 004)
tab_separated() {
    printf "name\tage\n"
}

# 9. Greet the person named in $1. For Ada, print: Hello, Ada! (Lesson 004)
greet() {
    printf "Hello, %s!\n" "$1"
}

# 10. Print $1 left-aligned in 6 columns, then a |. For ab: "ab    |"
# (Lesson 005)
pad_right() {
    printf "%-6s|\n" "$1"
}

# 11. Print $1 right-aligned in 6 columns, then a |. For ab: "    ab|"
# (Lesson 005)
pad_left() {
    printf "%6s|\n" "$1"
}

# 12. Print the number $1 with zeros in front, 3 digits wide. 7 gives 007.
# (Lesson 005)
zero_pad() {
    printf "%03d\n" "$1"
}

# 13. Print the number $1 with two decimal places. 3.14159 gives 3.14.
# (Lesson 005)
two_decimals() {
    printf "%.2f\n" "$1"
}

# 14. Print the number $1 in hexadecimal. 255 gives ff. (Lesson 005)
hex() {
    printf "%x\n" "$1"
}

# 15. Print the number $1 followed by a percent sign. 50 gives 50%. (Lesson 005)
percent() {
    printf "%d%%\n" "$1"
}

# 16. Print the price $1 with a dollar sign and two decimal places. 5 gives
# $5.00. (Lesson 005)
price() {
    printf '$%.2f\n' "$1"
}

# 17. Print a table row: the name $1 left-aligned in 8 columns, then the
# score $2 right-aligned in 4. For ada 97: "ada       97" (Lesson 005)
table_row() {
    printf "%-8s%4d\n" "$1" "$2"
}

# 18. Print every argument on its own line, with one printf. (Lesson 004)
one_per_line() {
    printf "%s\n" "$@"
}

# 19. Print every argument as a list item: "- " then the argument, one per
# line. Careful: the format itself starts with a dash. (Lesson 004)
bullet_list() {
    printf -- "- %s\n" "$@"
}

# 20. Print the two characters -n on a line of their own. (Lesson 006)
dash_n() {
    printf '%s\n' "-n"
}

# 21. Print this text exactly: C:\temp\new (Lesson 006)
backslashes() {
    printf '%s\n' 'C:\temp\new'
}

# 22. Print $1 exactly as it is, whatever it contains, then a newline.
# (Lesson 006)
print_exactly() {
    printf '%s\n' "$1"
}

# 23. Print "oops" on stderr, and nothing on stdout. (Lesson 007)
complain() {
    echo "oops" >&2
}

# 24. Print "result" on stdout and "log" on stderr. (Lesson 007)
both_streams() {
    echo "result"
    echo "log" >&2
}

# 25. Finish with a failing exit status (any but 0), printing nothing.
# (Lesson 008)
fail_quietly() {
    false
}

# 26. Run `false`, then print the exit status it finished with. (Lesson 008)
status_of_false() {
    false
    echo "$?"
}

# 27. Run `false`, then print: status was 1 - using $? to get the 1.
# (Lesson 008)
report_status() {
    false
    echo "status was $?"
}
