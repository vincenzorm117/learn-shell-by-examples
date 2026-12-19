# Worked answers for quiz 5: Conditionals
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# Inside a function, $1 and $2 are its arguments and "$@" is all of them;
# "$@" on its own line runs the arguments as a command. `return N` ends a
# function with status N. Section 7 covers both. Where a challenge says
# "succeed" or "fail", set the exit status and print nothing.

# 1. Run the command given as arguments ("$@"). Print "yes" if it succeeds and
# "no" if it fails. So `say_if_true true` prints yes. (Lesson 037)
say_if_true() {
    if "$@"; then
        echo yes
    else
        echo no
    fi
}

# 2. Print "positive", "negative" or "zero" for the whole number $1.
# (Lesson 038)
sign() {
    if (($1 > 0)); then
        echo positive
    elif (($1 < 0)); then
        echo negative
    else
        echo zero
    fi
}

# 3. Print the grade for the score $1: 90 and up is A, 80 and up is B, 70 and
# up is C, anything lower is F. (Lesson 038)
grade() {
    if (($1 >= 90)); then
        echo A
    elif (($1 >= 80)); then
        echo B
    elif (($1 >= 70)); then
        echo C
    else
        echo F
    fi
}

# 4. Succeed if $1 is empty (or not given), fail otherwise. Use [ ], not [[ ]].
# (Lesson 039)
is_empty() {
    [ -z "$1" ]
}

# 5. Succeed if $1 and $2 are exactly the same text. They may contain spaces
# or be empty. (Lesson 040)
same_text() {
    [[ $1 == "$2" ]]
}

# 6. Succeed only if $1 and $2 are both non-empty, using a single [[ ]].
# (Lesson 040)
both_set() {
    [[ -n $1 && -n $2 ]]
}

# 7. Print "set" if $1 is non-empty, or "empty" if it is empty. (Lesson 041)
has_value() {
    if [[ -n $1 ]]; then
        echo set
    else
        echo empty
    fi
}

# 8. Print whichever of $1 and $2 comes first in sort order. For pear apple:
# apple (Lesson 041)
sorts_first() {
    if [[ $1 < $2 ]]; then
        echo "$1"
    else
        echo "$2"
    fi
}

# 9. Succeed if the file name $1 ends in .txt. (Lesson 041)
is_txt() {
    [[ $1 == *.txt ]]
}

# 10. Succeed if $1 contains the text $2 anywhere. $2 is plain text: a * in
# it is a star, not a pattern. (Lesson 041)
contains() {
    [[ $1 == *"$2"* ]]
}

# 11. Succeed if $1 starts with the text $2. (Lesson 041)
starts_with() {
    [[ $1 == "$2"* ]]
}

# 12. Succeed if the name $1 is a hidden file name: it starts with a dot, but
# is not "." or "..". (Lesson 041)
is_hidden() {
    [[ $1 == .* && $1 != . && $1 != .. ]]
}

# 13. Print the larger of the numbers $1 and $2. (Lesson 042)
max() {
    if (($1 > $2)); then
        echo "$1"
    else
        echo "$2"
    fi
}

# 14. Succeed if the age $1 is 18 or more. Use -ge. (Lesson 042)
is_adult() {
    [[ $1 -ge 18 ]]
}

# 15. Succeed if the number $1 is between $2 and $3, both ends included.
# (Lesson 042)
in_range() {
    (($1 >= $2 && $1 <= $3))
}

# 16. Succeed if the number $1 is even. (Lesson 042)
is_even() {
    (($1 % 2 == 0))
}

# 17. Compare the numbers $1 and $2: print "less", "equal" or "greater"
# (what $1 is compared with $2). (Lesson 042)
compare() {
    if (($1 < $2)); then
        echo less
    elif (($1 == $2)); then
        echo equal
    else
        echo greater
    fi
}

# 18. Print "file", "folder" or "missing" for the path $1. (Lesson 043)
file_kind() {
    if [[ -f $1 ]]; then
        echo file
    elif [[ -d $1 ]]; then
        echo folder
    else
        echo missing
    fi
}

# 19. Succeed if $1 is a regular file that is not empty. (Lesson 043)
has_content() {
    [[ -f $1 && -s $1 ]]
}

# 20. Print the name of whichever of the files $1 and $2 is newer. If neither
# is newer, print $2. (Lesson 043)
newer() {
    if [[ $1 -nt $2 ]]; then
        echo "$1"
    else
        echo "$2"
    fi
}

# 21. If no file $1 exists yet, create it holding the line "new". If it
# exists, leave it as it is. Write it with: echo new > "$1" (Lesson 044)
make_once() {
    [[ -e $1 ]] || echo new >"$1"
}

# 22. If $1 is empty, print "missing argument" on stderr and return status 1.
# Otherwise print $1. (Lesson 044)
require_arg() {
    [[ -n $1 ]] || { echo "missing argument" >&2; return 1; }
    echo "$1"
}

# 23. `first_ok` is given two commands, $1 and $2 (single words such as true
# or false). Run $1; if it fails, run $2. Succeed if either succeeded.
# (Lesson 044)
first_ok() {
    $1 || $2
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
    if (($1 > 10)); then
        log_big
    else
        echo small
    fi
}

# 25. Succeed if $1 is not a folder (it may be a file, or not exist), using !.
# (Lesson 045)
not_a_folder() {
    [[ ! -d $1 ]]
}

# 26. Run the command "$@". Succeed if it fails, and fail if it succeeds.
# (Lesson 045)
expect_failure() {
    ! "$@"
}

# 27. For the day name $1 (Mon, Tue, Wed, Thu, Fri, Sat, Sun), print
# "weekday" or "weekend". Print "unknown" for anything else. Use case.
# (Lesson 046)
day_type() {
    case $1 in
        Mon | Tue | Wed | Thu | Fri) echo weekday ;;
        Sat | Sun) echo weekend ;;
        *) echo unknown ;;
    esac
}

# 28. For the HTTP status code $1, print "ok" for 200-299, "redirect" for
# 300-399, "client error" for 400-499 and "server error" for 500-599, and
# "unknown" for anything else (including 2 or 2000). Use case patterns, not
# arithmetic. (Lesson 047)
http_class() {
    case $1 in
        2[0-9][0-9]) echo ok ;;
        3[0-9][0-9]) echo redirect ;;
        4[0-9][0-9]) echo "client error" ;;
        5[0-9][0-9]) echo "server error" ;;
        *) echo unknown ;;
    esac
}

# 29. Print "yes" for y or yes, "no" for n or no, in any mix of upper and
# lower case (Yes, nO...), and "invalid" for anything else. (Lesson 047)
yes_no() {
    case $1 in
        [yY] | [yY][eE][sS]) echo yes ;;
        [nN] | [nN][oO]) echo no ;;
        *) echo invalid ;;
    esac
}

# 30. For $1 = 3, print 3, 2 and 1 on three lines; for 2, print 2 and 1; for
# 1, print 1. Print nothing for anything else. Use one case with ;& so that
# each number is printed by one echo. (Lesson 047)
countdown() {
    case $1 in
        3) echo 3 ;&
        2) echo 2 ;&
        1) echo 1 ;;
    esac
}

# 31. Print one line for each label that fits the word $1, in this order:
# "capital" if it starts with A-Z, "long" if it has 6 or more characters,
# "plural" if it ends in s. Print nothing if none fit. Use one case with ;;&.
# For Apples: capital, long, plural on three lines. (Lesson 047)
labels() {
    case $1 in
        [A-Z]*) echo capital ;;&
        ??????*) echo long ;;&
        *s) echo plural ;;
    esac
}

# 32. $1 is the word true or false. Print "on" or "off", using $1 itself as
# the command that if runs. (Lesson 048)
switch() {
    if $1; then
        echo on
    else
        echo off
    fi
}

# 33. Make the file $1 empty: create it if it is missing, and throw away its
# contents if it is not. Use the : command. (Lesson 048)
truncate_file() {
    : >"$1"
}
