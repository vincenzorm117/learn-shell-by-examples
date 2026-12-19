# Quiz 7: Functions (lessons 060-071)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 7
# Check just one challenge, such as number 3: ./quiz 7 3
# Worked answers: quiz_answers.sh, next to this file

# 1. Print "Hello, NAME!" for the name in $1. (Lesson 061)
greet() {
    todo
}

# 2. Print how many arguments were given. (Lesson 061)
arg_count() {
    todo
}

# 3. Print the second argument. Print an empty line if there is none.
# (Lesson 061)
second() {
    todo
}

# 4. Print the first two arguments the other way round, with a space between.
# For a b: "b a" (Lesson 061)
swap() {
    todo
}

# 5. Call the given `count` with every argument except the first, passed on
# unchanged, so that its output is what yours prints. (Lesson 062)
# --- given ---
count() {
    echo "$# argument(s)"
}
# --- end given ---
count_rest() {
    todo
}

# 6. $1 is a label. Print "LABEL: ITEM" for each of the other arguments.
# For fruit apple pear: "fruit: apple" and "fruit: pear" (Lesson 062)
tag() {
    todo
}

# 7. The arguments come in pairs: a key, then its value. Print "key=value"
# for each pair, one per line. For a 1 b 2: "a=1" and "b=2" (Lesson 062)
pairs() {
    todo
}

# 8. Print "Hello, NAME!", where NAME is $1, or "world" when $1 is missing
# or empty. (Lesson 063)
greet_default() {
    todo
}

# 9. Print the word $1 repeated $2 times on one line, with spaces between.
# If $2 is missing, repeat it 3 times. For hip 2: "hip hip" (Lesson 063)
repeat_word() {
    todo
}

# 10. Set the global variable `color` to "blue", but only if it is unset or
# empty. Use :=. (Lesson 063)
default_color() {
    todo
}

# 11. Succeed if the number $1 is greater than 0, fail otherwise. Print
# nothing. (Lesson 064)
is_positive() {
    todo
}

# 12. Check that $1 is a port number. Return 0 if it is a whole number from 1
# to 65535, 1 if it is a whole number out of that range, and 2 if it is not a
# whole number (made only of digits) at all. Print nothing. (Lesson 064)
valid_port() {
    todo
}

# 13. Print the sum of all the arguments. Use local variables: the caller's
# variables called total, n and arg must not change. (Lesson 065)
sum_args() {
    todo
}

# 14. Call the given `show_mode` so that it prints "mode: $1", without
# changing the global variable `mode`. (Lesson 065)
# --- given ---
show_mode() {
    echo "mode: $mode"
}
# --- end given ---
with_mode() {
    todo
}

# 15. Print the number $1 times 4. Get there by calling the given `double`
# twice, capturing its output with $( ). (Lesson 066)
# --- given ---
double() {
    echo $(($1 * 2))
}
# --- end given ---
quadruple() {
    todo
}

# 16. Print the initials of the arguments, using the given `first_char`. For
# Grace Brewster Hopper: "GBH" (Lesson 066)
# --- given ---
first_char() {
    echo "${1:0:1}"
}
# --- end given ---
initials() {
    todo
}

# 17. Print $1 divided by $2 (whole numbers). If $2 is 0, print "division by
# zero" on stderr, nothing on stdout, and return 1. (Lesson 066)
safe_div() {
    todo
}

# 18. Print "N items" where N is what `safe_div $1 $2` prints, or "no
# result" if safe_div fails. Use the status of the assignment. (Lesson 066)
share() {
    todo
}

# 19. Set the variable whose name is $1 to the value $2, using a nameref.
# (Lesson 067)
set_to() {
    todo
}

# 20. Add 1 to the number in the variable whose name is $1. (Lesson 067)
increment() {
    todo
}

# 21. $1 and $2 are variable names; the other arguments are numbers (at least
# one). Set the first variable to the smallest number and the second to the
# largest. (Lesson 067)
min_max() {
    todo
}

# 22. Print the factorial of $1 (1 * 2 * ... * $1, and 1 for 0), using
# recursion: the function calls itself. (Lesson 068)
factorial() {
    todo
}

# 23. Print $1 to the power $2 ($2 is 0 or more), using recursion. (Lesson 068)
power() {
    todo
}

# 24. Print the numbers from $1 down to 1, one per line, then "liftoff". Use
# recursion, not a loop. For 0, print only "liftoff". (Lesson 068)
countdown() {
    todo
}

# 25. Print "[CALLER] MESSAGE": CALLER is the name of the function that called
# log_msg, and MESSAGE is all the arguments. (Lesson 069)
log_msg() {
    todo
}

# 26. Read lines from stdin and print each one in capitals. (Lesson 070)
shout_lines() {
    todo
}

# 27. Save the output of the given `report` into the file named $1. Print
# nothing. (Lesson 070)
# --- given ---
report() {
    echo "sales: 10"
    echo "costs: 4"
}
# --- end given ---
save_report() {
    todo
}

# 28. Load the file at the path $1 with source, then call the function
# `hello` it defines. (Lesson 071)
load_and_hello() {
    todo
}
