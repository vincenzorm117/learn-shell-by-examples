# Quiz 5: Conditionals (lessons 037-048)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 5
# Check just one challenge, such as number 3: ./quiz 5 3
# Worked answers: quiz_answers.sh, next to this file
#
# Inside a function, $1 and $2 are its arguments and "$@" is all of them;
# "$@" on its own line runs the arguments as a command. `return N` ends a
# function with status N. Section 7 covers both. Where a challenge says
# "succeed" or "fail", set the exit status and print nothing.

# 1. Run the command given as arguments ("$@"). Print "yes" if it succeeds and
# "no" if it fails. So `say_if_true true` prints yes. (Lesson 037)
say_if_true() {
    todo
}

# 2. Print "positive", "negative" or "zero" for the whole number $1.
# (Lesson 038)
sign() {
    todo
}

# 3. Print the grade for the score $1: 90 and up is A, 80 and up is B, 70 and
# up is C, anything lower is F. (Lesson 038)
grade() {
    todo
}

# 4. Succeed if $1 is empty (or not given), fail otherwise. Use [ ], not [[ ]].
# (Lesson 039)
is_empty() {
    todo
}

# 5. Succeed if $1 and $2 are exactly the same text. They may contain spaces
# or be empty. (Lesson 040)
same_text() {
    todo
}

# 6. Succeed only if $1 and $2 are both non-empty, using a single [[ ]].
# (Lesson 040)
both_set() {
    todo
}

# 7. Print "set" if $1 is non-empty, or "empty" if it is empty. (Lesson 041)
has_value() {
    todo
}

# 8. Print whichever of $1 and $2 comes first in sort order. For pear apple:
# apple (Lesson 041)
sorts_first() {
    todo
}

# 9. Succeed if the file name $1 ends in .txt. (Lesson 041)
is_txt() {
    todo
}

# 10. Succeed if $1 contains the text $2 anywhere. $2 is plain text: a * in
# it is a star, not a pattern. (Lesson 041)
contains() {
    todo
}

# 11. Succeed if $1 starts with the text $2. (Lesson 041)
starts_with() {
    todo
}

# 12. Succeed if the name $1 is a hidden file name: it starts with a dot, but
# is not "." or "..". (Lesson 041)
is_hidden() {
    todo
}

# 13. Print the larger of the numbers $1 and $2. (Lesson 042)
max() {
    todo
}

# 14. Succeed if the age $1 is 18 or more. Use -ge. (Lesson 042)
is_adult() {
    todo
}

# 15. Succeed if the number $1 is between $2 and $3, both ends included.
# (Lesson 042)
in_range() {
    todo
}

# 16. Succeed if the number $1 is even. (Lesson 042)
is_even() {
    todo
}

# 17. Compare the numbers $1 and $2: print "less", "equal" or "greater"
# (what $1 is compared with $2). (Lesson 042)
compare() {
    todo
}

# 18. Print "file", "folder" or "missing" for the path $1. (Lesson 043)
file_kind() {
    todo
}

# 19. Succeed if $1 is a regular file that is not empty. (Lesson 043)
has_content() {
    todo
}

# 20. Print the name of whichever of the files $1 and $2 is newer. If neither
# is newer, print $2. (Lesson 043)
newer() {
    todo
}

# 21. If no file $1 exists yet, create it holding the line "new". If it
# exists, leave it as it is. Write it with: echo new > "$1" (Lesson 044)
make_once() {
    todo
}

# 22. If $1 is empty, print "missing argument" on stderr and return status 1.
# Otherwise print $1. (Lesson 044)
require_arg() {
    todo
}

# 23. `first_ok` is given two commands, $1 and $2 (single words such as true
# or false). Run $1; if it fails, run $2. Succeed if either succeeded.
# (Lesson 044)
first_ok() {
    todo
}

# 24. `safe_check`: if the number $1 is over 10, run the given command `log_big`
# (which may fail!); otherwise print "small". Never print "small" for a number
# over 10, even when log_big fails. (Lesson 044)
# --- given ---
log_big() {
    echo "big"
    return 1
}
# --- end given ---
safe_check() {
    todo
}

# 25. Succeed if $1 is not a folder (it may be a file, or not exist), using !.
# (Lesson 045)
not_a_folder() {
    todo
}

# 26. Run the command "$@". Succeed if it fails, and fail if it succeeds.
# (Lesson 045)
expect_failure() {
    todo
}

# 27. For the day name $1 (Mon, Tue, Wed, Thu, Fri, Sat, Sun), print
# "weekday" or "weekend". Print "unknown" for anything else. Use case.
# (Lesson 046)
day_type() {
    todo
}

# 28. For the HTTP status code $1, print "ok" for 200-299, "redirect" for
# 300-399, "client error" for 400-499 and "server error" for 500-599, and
# "unknown" for anything else (including 2 or 2000). Use case patterns, not
# arithmetic. (Lesson 047)
http_class() {
    todo
}

# 29. Print "yes" for y or yes, "no" for n or no, in any mix of upper and
# lower case (Yes, nO...), and "invalid" for anything else. (Lesson 047)
yes_no() {
    todo
}

# 30. For $1 = 3, print 3, 2 and 1 on three lines; for 2, print 2 and 1; for
# 1, print 1. Print nothing for anything else. Use one case with ;& so that
# each number is printed by one echo. (Lesson 047)
countdown() {
    todo
}

# 31. Print one line for each label that fits the word $1, in this order:
# "capital" if it starts with A-Z, "long" if it has 6 or more characters,
# "plural" if it ends in s. Print nothing if none fit. Use one case with ;;&.
# For Apples: capital, long, plural on three lines. (Lesson 047)
labels() {
    todo
}

# 32. $1 is the word true or false. Print "on" or "off", using $1 itself as
# the command that if runs. (Lesson 048)
switch() {
    todo
}

# 33. Make the file $1 empty: create it if it is missing, and throw away its
# contents if it is not. Use the : command. (Lesson 048)
truncate_file() {
    todo
}
