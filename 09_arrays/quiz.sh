# Quiz 9: Arrays (lessons 087-097)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 9
# Check just one challenge, such as number 3: ./quiz 9 3
# Worked answers: quiz_answers.sh, next to this file
#
# Several challenges work on a global array such as LIST or CONFIG. The tests
# create it before calling your function.

# 1. Set the global array COLORS to three elements: red, green and blue.
# (Lesson 087)
make_colors() {
    todo
}

# 2. Print the number of arguments, counted by storing them in an array
# first. (Lesson 087)
count_items() {
    todo
}

# 3. Print the last argument. There is always at least one. (Lesson 087)
last_item() {
    todo
}

# 4. Append $1 as one new element to the end of the global array FRUITS.
# (Lesson 088)
add_fruit() {
    todo
}

# 5. Print every argument inside square brackets, one per line: a "b c"
# gives [a] and [b c]. (Lesson 089)
bracket_each() {
    todo
}

# 6. Print all arguments joined by commas, on one line: a "b c" gives a,b c.
# No arguments give an empty line. (Lesson 089)
join_commas() {
    todo
}

# 7. Succeed (status 0) if $1 is equal to one of the other arguments, and
# fail otherwise. contains "b c" a "b c" succeeds; contains b "b c" fails.
# (Lesson 089)
contains() {
    todo
}

# 8. Print the indices of the global array SPARSE, separated by spaces. For
# SPARSE=([2]=a [5]=b): 2 5 (Lesson 090)
indices() {
    todo
}

# 9. Print the arguments in reverse order, one per line. (Lesson 090)
reverse_args() {
    todo
}

# 10. Print the position (from 0) of the first argument after $1 that equals
# $1, or -1 if there is none. index_of b a b c prints 1. (Lesson 090)
index_of() {
    todo
}

# 11. Print every argument except the first and the last, one per line. With
# two arguments or fewer, print nothing. (Lesson 091)
middle() {
    todo
}

# 12. Print the first $1 of the remaining arguments, one per line. If there
# are fewer than $1, print them all. first_n 2 a b c prints a and b.
# (Lesson 091)
first_n() {
    todo
}

# 13. Remove the element at index $1 from the global array LIST. The other
# elements keep their indices. (Lesson 092)
remove_index() {
    todo
}

# 14. Remove every empty element from the global array LIST, and renumber it
# so its indices are 0, 1, 2... (Lesson 092)
compact() {
    todo
}

# 15. Read every line of stdin into the global array LINES, one line per
# element, without the newlines. (Lesson 093)
read_lines() {
    todo
}

# 16. Print the number of lines on stdin. (Lesson 093)
count_lines() {
    todo
}

# 17. Print the longest argument. If several are the longest, print the
# first of them. (Lesson 094)
longest() {
    todo
}

# 18. $1 is the name of an array of numbers. Print their sum. For nums=(1 2 3),
# sum_of nums prints 6. An empty array gives 0. (Lesson 094)
sum_of() {
    todo
}

# 19. $1 is the name of an array. Append $2 to it. (Lesson 094)
append_to() {
    todo
}

# 20. Print the capital of the country $1, from this table: France Paris,
# Japan Tokyo, Peru Lima, New Zealand Wellington. For any other country print
# unknown. Use an associative array. (Lesson 095)
capital_of() {
    todo
}

# 21. $1 is the name of an associative array. Succeed if it has the key $2
# (even with an empty value), and fail otherwise. (Lesson 095)
has_key() {
    todo
}

# 22. Print the arguments without repeats: each one only the first time it
# appears, in their original order, one per line. (Lesson 095)
unique() {
    todo
}

# 23. Print the number of entries in the global associative array CONFIG.
# (Lesson 095)
config_size() {
    todo
}

# 24. Print every entry of the global associative array CONFIG as key=value,
# one per line, sorted by key. (Lesson 096)
print_config() {
    todo
}

# 25. Count how many times each argument appears. Print "word count" lines,
# sorted by word: a b a gives "a 2" and "b 1". (Lesson 096)
count_words() {
    todo
}

# 26. Set the global array SORTED to the arguments, which are numbers, sorted
# from smallest to largest. (Lesson 097)
sort_numbers() {
    todo
}

# 27. Sort the global array NAMES in place, in byte order (LC_ALL=C).
# Elements may contain spaces. (Lesson 097)
sort_names() {
    todo
}
