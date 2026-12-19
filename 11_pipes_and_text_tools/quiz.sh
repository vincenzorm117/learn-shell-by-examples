# Quiz 11: Pipes and text tools (lessons 111-125)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 11
# Check just one challenge, such as number 3: ./quiz 11 3
# Worked answers: quiz_answers.sh, next to this file
#
# Most challenges are filters: they read lines on stdin and print to stdout,
# so they can be used in a pipeline: printf 'a\nb\n' | count_lines
# To try one by hand, source this file first: source quiz.sh

# 1. Run the command given in "$@", sort its output and print it. Finish with
# the exit status of the command itself, not that of sort.
# sort_output_of printf '%s\n' b a  prints a, b and succeeds. (Lesson 112)
sort_output_of() {
    todo
}

# 2. Print the lines that contain ERROR (in capitals). (Lesson 113)
only_errors() {
    todo
}

# 3. Print how many lines contain the text $1, in any mix of upper and lower
# case. Print 0 if none do. (Lesson 113)
count_matches() {
    todo
}

# 4. Print the lines that are neither empty nor comments (a comment line
# starts with #). (Lesson 113)
drop_comments() {
    todo
}

# 5. Succeed if stdin contains $1 as a whole word, else fail. Print nothing.
# For "the cat sat", cat succeeds but ca fails. (Lesson 114)
has_word() {
    todo
}

# 6. Print every whole number (a run of digits) in the input, one per line.
# "box 12, shelf 7" gives 12 then 7. (Lesson 114)
numbers_only() {
    todo
}

# 7. Each line is "Last, First". Print it as "First Last".
# "Lovelace, Ada" gives "Ada Lovelace". (Lesson 115)
swap_names() {
    todo
}

# 8. On every line, turn each run of spaces into one space, and remove spaces
# at the start and the end. "  a   b  " gives "a b". (Lesson 115)
squeeze_spaces() {
    todo
}

# 9. Print only line number $1 of the input. (Lesson 116)
line_n() {
    todo
}

# 10. Print the lines between a line that is exactly BEGIN and a line that
# is exactly END, without those two lines. There is one such block.
# (Lesson 116)
between_markers() {
    todo
}

# 11. Print the second field of each line. Fields are separated by any
# number of spaces. (Lesson 117)
second_column() {
    todo
}

# 12. Each line is "name amount". Print the total of the amounts, or 0 if
# there are no lines. (Lesson 118)
sum_column() {
    todo
}

# 13. Each line is "name amount". Print the names whose amount is greater
# than $1. (Lesson 118)
more_than() {
    todo
}

# 14. The input is comma-separated. Print field number $1 of each line.
# (Lesson 119)
csv_field() {
    todo
}

# 15. Print the input in capital letters. (Lesson 119)
upper() {
    todo
}

# 16. Delete every character except digits and newlines.
# "tel: 555-0101" gives 5550101. (Lesson 119)
digits_only() {
    todo
}

# 17. Print each distinct line once, in sorted order. (Lesson 120)
unique_sorted() {
    todo
}

# 18. Each line is "name age". Print the lines sorted by age, youngest first.
# Ages are whole numbers, and 9 comes before 10. (Lesson 120)
sort_by_age() {
    todo
}

# 19. Each line is a whole number, maybe negative. Print the largest.
# (Lesson 120)
max_value() {
    todo
}

# 20. Print the number of lines, with no spaces around it. (Lesson 121)
count_lines() {
    todo
}

# 21. Print every line except the first (a header). (Lesson 121)
without_header() {
    todo
}

# 22. Print the last two lines. (Lesson 121)
last_two() {
    todo
}

# 23. Print the paths of all files (not folders) whose names end in .sh,
# anywhere under the current folder, sorted, each starting with ./
# For example: ./bin/run.sh (Lesson 122)
find_sh_files() {
    todo
}

# 24. Delete every file whose name ends in .tmp, anywhere under the current
# folder. Names may contain spaces. Leave other files alone. (Lesson 123)
remove_tmp_files() {
    todo
}

# 25. Join all the input lines into one line, separated by commas.
# (Lesson 124)
join_with_commas() {
    todo
}

# 26. Print each distinct line with how many times it appears, as "line
# count", most frequent first; lines with the same count in alphabetical
# order. (Lesson 125)
word_counts() {
    todo
}

# 27. Print the most common word in the text, in lower case. A word is a run
# of letters (a-z, A-Z), and case does not matter: The and the are the same
# word. If there is a tie, print the one first in alphabetical order.
# (Lesson 125)
top_word() {
    todo
}
