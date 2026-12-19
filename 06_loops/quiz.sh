# Quiz 6: Loops (lessons 049-059)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 6
# Check just one challenge, such as number 3: ./quiz 6 3
# Worked answers: quiz_answers.sh, next to this file
#
# A function's arguments work like a script's: "$@" is all of them and $# is
# how many. Challenges that read "stdin" get their input the way a script
# does from a pipe: read it with while read. The worked answers write
# `local n=0` to keep a variable inside its function (lesson 065); you can
# leave `local` out for now.

# 1. For each argument, print "Hello, NAME!" on its own line. Names may have
# spaces. (Lesson 049)
greet_all() {
    todo
}

# 2. Print how many words $1 has, counting them with a for loop. Words are
# separated by spaces and contain no * or ? characters. (Lesson 049)
count_words() {
    todo
}

# 3. Print the name of each .txt file in the current folder, one per line, in
# sorted order. Print nothing at all if there are none. (Lesson 050)
list_txt() {
    todo
}

# 4. Print how many files and folders the current folder holds (not counting
# hidden ones). Print 0 if it is empty. (Lesson 050)
count_entries() {
    todo
}

# 5. Print the numbers 1 to $1, one per line. Print nothing for 0.
# (Lesson 051)
count_to() {
    todo
}

# 6. Count down from $1 in steps of $2, while the number stays above 0, one
# per line. For 10 3: 10, 7, 4, 1 (Lesson 051)
count_down_by() {
    todo
}

# 7. Print the sum 1 + 2 + ... + $1. Print 0 for 0. (Lesson 051)
sum_to() {
    todo
}

# 8. Print a triangle of stars with $1 rows: the first row has one *, the
# second two, and so on. (Lesson 051)
triangle() {
    todo
}

# 9. The Collatz steps: starting from $1, halve the number if it is even, or
# make it 3n+1 if it is odd, until it reaches 1. Print how many steps that
# took. For 6: 8. For 1: 0. (Lesson 052)
collatz_steps() {
    todo
}

# 10. Print the sum of the digits of the number $1, using a while loop with
# % and /. For 1234: 10 (Lesson 052)
digit_sum() {
    todo
}

# 11. Print the smallest power of 2 (1, 2, 4, 8, ...) that is greater than
# $1, using until. For 100: 128. For 128: 256 (Lesson 053)
power_above() {
    todo
}

# 12. Print the first argument that is a negative number, then stop. Print
# nothing if there is none. (Lesson 054)
first_negative() {
    todo
}

# 13. Print each argument on its own line, but skip empty ones. Use continue.
# (Lesson 054)
skip_empty() {
    todo
}

# 14. $1 is a target, and the other arguments are numbers. Print the first
# two numbers (in the order they are given, the first one earlier in the list)
# that add up to the target, as "a b". Print "none" if no pair does. For
# 7 1 3 4 6: "1 6" (Lesson 054)
find_pair() {
    todo
}

# 15. Read lines from stdin and print each one with its number in front:
# "1: text". Keep spaces and backslashes as they are, and do not lose a last
# line that has no newline. (Lesson 055)
number_lines() {
    todo
}

# 16. Print how many lines stdin has, including a last line without a
# newline. Print 0 for empty input. (Lesson 055)
count_lines() {
    todo
}

# 17. Print the longest line on stdin, exactly as it is. If several are
# equally long, print the first of them. (Lesson 055)
longest_line() {
    todo
}

# 18. Each line on stdin is "name:age". Print "NAME is AGE" for each.
# (Lesson 055)
name_ages() {
    todo
}

# 19. Print all the arguments joined by commas, with no spaces added. For
# a "b c" d: "a,b c,d". Print an empty line for no arguments. (Lesson 056)
join_commas() {
    todo
}

# 20. Print the last argument. Print nothing if there are none. (Lesson 056)
last_arg() {
    todo
}

# 21. Print the longest argument (the first one, if several are as long).
# (Lesson 056)
longest_arg() {
    todo
}

# 22. Print the even numbers from 0 to 20 on one line, separated by spaces,
# with a single brace expansion. (Lesson 057)
evens() {
    todo
}

# 23. Print the numbers from $1 to $2, one per line. Print nothing if $1 is
# greater than $2. (Lesson 057)
range() {
    todo
}

# 24. The given command `numbers` prints some numbers, one per line. Set the
# global variable `total` to their sum. Careful: a pipe into the loop would
# lose the variable. (Lesson 058)
# --- given ---
numbers() {
    printf '%s\n' 4 10 -2 30
}
# --- end given ---
sum_numbers() {
    todo
}

# 25. Show a select menu of the arguments, read a choice from stdin, and print
# the first item chosen that is on the menu, then stop. Ignore numbers that
# are not on the menu. If the input ends first, print nothing. (Lesson 059)
choose() {
    todo
}
