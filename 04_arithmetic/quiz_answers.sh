# Worked answers for quiz 4: Arithmetic
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# Unless a challenge says otherwise, the arguments are whole numbers.

# 1. Print the sum of $1 and $2. 2 3 gives 5. (Lesson 029)
add() {
    echo $(( $1 + $2 ))
}

# 2. Print $1 to the power of $2. 2 10 gives 1024. (Lesson 029)
power() {
    echo $(( $1 ** $2 ))
}

# 3. Set the variable area to $1 times $2. Print nothing. (Lesson 029)
set_area() {
    area=$(( $1 * $2 ))
}

# 4. Succeed (status 0) if $1 is greater than $2, and fail otherwise.
# (Lesson 030)
is_bigger() {
    (( $1 > $2 ))
}

# 5. Succeed if $1 is even, and fail if it is odd. (Lessons 030 and 031)
is_even() {
    (( $1 % 2 == 0 ))
}

# 6. Succeed if $1 is from 1 to 10, including 1 and 10, and fail otherwise.
# (Lesson 030)
in_range() {
    (( $1 >= 1 && $1 <= 10 ))
}

# 7. Print $1 divided by $2, as bash does it. 7 2 gives 3. (Lesson 031)
divide() {
    echo $(( $1 / $2 ))
}

# 8. Print the remainder of $1 divided by $2. 7 2 gives 1. (Lesson 031)
remainder() {
    echo $(( $1 % $2 ))
}

# 9. Print how many times $2 goes into $1, a space, and what is left over.
# 17 5 gives: 3 2 (Lesson 031)
divmod() {
    echo "$(( $1 / $2 )) $(( $1 % $2 ))"
}

# 10. Print how many boxes are needed to pack $1 items, $2 to a box. 21 10
# gives 3; 20 10 gives 2. (Lesson 031)
boxes_needed() {
    echo $(( ($1 + $2 - 1) / $2 ))
}

# 11. Print $1 modulo $2 as a number from 0 to $2 - 1, even when $1 is
# negative. -7 3 gives 2. (Lesson 031)
wrap() {
    echo $(( ($1 % $2 + $2) % $2 ))
}

# 12. Print what percentage $1 is of $2, as a whole number (drop any
# fraction). 1 3 gives 33. (Lesson 031)
percent_of() {
    echo $(( 100 * $1 / $2 ))
}

# 13. $1 is a number of seconds. Print it as minutes:seconds, with the
# seconds always two digits. 125 gives 2:05. (Lessons 005 and 031)
clock() {
    printf '%d:%02d\n' $(( $1 / 60 )) $(( $1 % 60 ))
}

# 14. Add 1 to the variable count. (Lesson 032)
increment() {
    (( count++ ))
}

# 15. Add $1 to the variable score. (Lesson 032)
add_points() {
    (( score += $1 ))
}

# 16. Double the variable n. (Lesson 032)
double_it() {
    (( n *= 2 ))
}

# 17. Print the variable i, and add 1 to it, both in one $(( )).
# (Lesson 032)
take_ticket() {
    echo $(( i++ ))
}

# 18. $1 is a hexadecimal number such as ff. Print it in base 10: 255
# (Lesson 033)
from_hex() {
    echo $(( 16#$1 ))
}

# 19. $1 is a binary number such as 101. Print it in base 10: 5 (Lesson 033)
from_binary() {
    echo $(( 2#$1 ))
}

# 20. Print the number $1 in hexadecimal. 255 gives ff. (Lesson 033)
to_hex() {
    printf '%x\n' "$1"
}

# 21. $1 is a number that may have zeros in front, such as 08. Print it
# without them, as a base-10 number: 8. 010 gives 10. (Lesson 034)
strip_zeros() {
    echo $(( 10#$1 ))
}

# 22. $1 is a month as two digits, 01 to 12. Print the number of the month
# after it, without a zero in front. 08 gives 9, and 12 gives 1. (Lesson 034)
next_month() {
    echo $(( 10#$1 % 12 + 1 ))
}

# 23. Print $1 divided by $2 with exactly two decimals. 10 4 gives 2.50.
# $1 and $2 may be decimals too. (Lesson 035)
divide_decimal() {
    awk -v a="$1" -v b="$2" 'BEGIN { printf "%.2f\n", a / b }'
}

# 24. $1 is a temperature in Fahrenheit, possibly a decimal. Print it in
# Celsius, (f - 32) * 5 / 9, with one decimal. 212 gives 100.0. (Lesson 035)
to_celsius() {
    awk -v f="$1" 'BEGIN { printf "%.1f\n", (f - 32) * 5 / 9 }'
}

# 25. Succeed if $1 is a whole number, possibly with a minus sign in front,
# such as 42, -7 or 007. Fail for anything else: 3.5, "", 12abc, "1 2", -.
# (Lesson 036)
is_int() {
    [[ $1 =~ ^-?[0-9]+$ ]]
}

# 26. Print a random whole number from 1 to 6, like a dice roll.
# (Lessons 015 and 031)
roll_die() {
    echo $(( RANDOM % 6 + 1 ))
}

# 27. $1 and $2 should be whole numbers of digits only, such as 12 or 007.
# If both are, print their sum. Otherwise print "not a number" on stderr and
# fail (return 1). (Lessons 007 and 036)
safe_add() {
    if [[ $1 =~ ^[0-9]+$ && $2 =~ ^[0-9]+$ ]]; then
        echo $(( 10#$1 + 10#$2 ))
    else
        echo "not a number" >&2
        return 1
    fi
}
