# Worked answers for quiz 3: Quoting and expansion
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# Several challenges use `count`, given below: it prints how many arguments
# it received, so it shows how your words were split. Each challenge runs in
# a fresh empty folder; some tests put files there first.

# --- given ---
count() {
    echo "$#"
}

three_lines() {
    printf 'one\ntwo\n\n\n'
}

get_answer() {
    echo 42
    return 3
}
# --- end given ---

# 1. Print this text exactly: Cost: $5 for $name (Lesson 018)
cost_literal() {
    echo 'Cost: $5 for $name'
}

# 2. Print $1 inside single quotes. For Ada, print: 'Ada' (Lesson 018)
single_quoted() {
    echo "'$1'"
}

# 3. Print $1 inside double quotes, after "Hello, ". For Ada, print:
# Hello, "Ada"! (Lesson 018)
greet_quoted() {
    echo "Hello, \"$1\"!"
}

# 4. Print "Total: $" followed by the value of $1. For 5, print: Total: $5
# (Lesson 019)
total_dollars() {
    echo "Total: \$$1"
}

# 5. Print: It's $1's turn. For Ada: It's Ada's turn (Lesson 018)
whose_turn() {
    echo "It's $1's turn"
}

# 6. Print $1, a tab, then $2, using $'...' for the tab. (Lesson 020)
tab_join() {
    echo "$1"$'\t'"$2"
}

# 7. Set the variable nl to a single newline character. (Lesson 020)
set_newline() {
    nl=$'\n'
}

# 8. Set the variable quote to a single ' character. (Lessons 018 and 020)
set_quote() {
    quote="'"
}

# 9. Print $1 with its spaces tidied: no spaces at the start or end, and one
# space between words. "  a   b  " gives "a b". This is a rare case where
# you want word splitting. (Lesson 021)
squeeze() {
    echo $1
}

# 10. Use count to print how many words $1 splits into. For "one two  three",
# print 3. (Lesson 021)
word_count() {
    count $1
}

# 11. Call count so that it always receives $1 as exactly one argument, and
# so prints 1, even when $1 is empty or has spaces. (Lesson 021)
one_word() {
    count "$1"
}

# 12. Print a single *, whatever files are in the folder. (Lesson 022)
print_star() {
    echo '*'
}

# 13. Use count to print how many .txt files the current folder holds.
# There is always at least one. (Lesson 022)
txt_count() {
    count *.txt
}

# 14. Print the names of the .txt files in the current folder, one per line.
# (Lesson 022)
list_txt() {
    printf '%s\n' *.txt
}

# 15. Create an empty file whose name is $1. The name may hold spaces or a *.
# (Lesson 023)
make_file() {
    touch "$1"
}

# 16. Remove the file whose name is $1, and no other file. (Lesson 023)
remove_file() {
    rm "$1"
}

# 17. Print: file1.txt file2.txt file3.txt using brace expansion. (Lesson 024)
three_files() {
    echo file{1..3}.txt
}

# 18. Print the numbers from 10 down to 1, on one line, separated by spaces.
# (Lesson 024)
countdown() {
    echo {10..1}
}

# 19. Print every pairing of a letter (x, y) with a number (1, 2, 3):
# x1 x2 x3 y1 y2 y3 (Lesson 024)
combos() {
    echo {x,y}{1,2,3}
}

# 20. Print $1, a space, then $1 with .bak added. For app.conf:
# app.conf app.conf.bak (Try brace expansion. Lesson 024)
backup_names() {
    echo "$1"{,.bak}
}

# 21. Print the path of a folder called docs in the home folder, using ~.
# If home is /home/ada, print /home/ada/docs (Lesson 025)
home_docs() {
    echo ~/docs
}

# 22. Print a ~ on its own, not your home folder. (Lesson 025)
literal_tilde() {
    echo '~'
}

# 23. Set the variable os to the output of the command: uname -s
# (Lesson 026)
set_os() {
    os=$(uname -s)
}

# 24. Set the variable text to the output of three_lines (given above).
# (Lesson 026)
capture_text() {
    text=$(three_lines)
}

# 25. Run get_answer (given above). Put what it prints in the variable answer
# and its exit status in the variable status. (Lesson 026)
answer_and_status() {
    answer=$(get_answer)
    status=$?
}

# 26. Set the variable pattern to the text *.txt, then use it, unquoted, to
# print the names of the matching files on one line with echo. (Lesson 027)
glob_from_variable() {
    pattern='*.txt'
    echo $pattern
}

# 27. Print how many arguments the function was given. (Lesson 028)
count_args() {
    echo "$#"
}

# 28. Pass all your arguments on to count, each one kept whole. For "a b" c,
# count prints 2. (Lesson 028)
pass_along() {
    count "$@"
}

# 29. Pass all your arguments to count joined into a single argument. count
# then prints 1. (Lesson 028)
as_one() {
    count "$*"
}

# 30. Print all the arguments on one line, joined by commas. For a "b c" d,
# print: a,b c,d (Lesson 028)
join_commas() {
    (IFS=,; echo "$*")
}

# 31. Replace the arguments with three: red, "dark blue" and green. Then print
# how many there are and the second one: 3 dark blue (Lesson 028)
set_colors() {
    set -- red "dark blue" green
    echo "$# $2"
}
