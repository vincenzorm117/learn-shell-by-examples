# Worked answers for quiz 6: Loops
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# A function's arguments work like a script's: "$@" is all of them and $# is
# how many. Challenges that read "stdin" get their input the way a script
# does from a pipe: read it with while read. The worked answers write
# `local n=0` to keep a variable inside its function (lesson 065); you can
# leave `local` out for now.

# 1. For each argument, print "Hello, NAME!" on its own line. Names may have
# spaces. (Lesson 049)
greet_all() {
    for name in "$@"; do
        echo "Hello, $name!"
    done
}

# 2. Print how many words $1 has, counting them with a for loop. Words are
# separated by spaces and contain no * or ? characters. (Lesson 049)
count_words() {
    local n=0
    for word in $1; do
        ((n++))
    done
    echo "$n"
}

# 3. Print the name of each .txt file in the current folder, one per line, in
# sorted order. Print nothing at all if there are none. (Lesson 050)
list_txt() {
    for f in *.txt; do
        [[ -e $f ]] || continue
        echo "$f"
    done
}

# 4. Print how many files and folders the current folder holds (not counting
# hidden ones). Print 0 if it is empty. (Lesson 050)
count_entries() {
    local n=0
    for f in *; do
        [[ -e $f ]] && ((n++))
    done
    echo "$n"
}

# 5. Print the numbers 1 to $1, one per line. Print nothing for 0.
# (Lesson 051)
count_to() {
    for ((i = 1; i <= $1; i++)); do
        echo "$i"
    done
}

# 6. Count down from $1 in steps of $2, while the number stays above 0, one
# per line. For 10 3: 10, 7, 4, 1 (Lesson 051)
count_down_by() {
    for ((i = $1; i > 0; i -= $2)); do
        echo "$i"
    done
}

# 7. Print the sum 1 + 2 + ... + $1. Print 0 for 0. (Lesson 051)
sum_to() {
    local total=0
    for ((i = 1; i <= $1; i++)); do
        ((total += i))
    done
    echo "$total"
}

# 8. Print a triangle of stars with $1 rows: the first row has one *, the
# second two, and so on. (Lesson 051)
triangle() {
    local row=""
    for ((i = 1; i <= $1; i++)); do
        row+="*"
        echo "$row"
    done
}

# 9. The Collatz steps: starting from $1, halve the number if it is even, or
# make it 3n+1 if it is odd, until it reaches 1. Print how many steps that
# took. For 6: 8. For 1: 0. (Lesson 052)
collatz_steps() {
    local n=$1 steps=0
    while ((n != 1)); do
        if ((n % 2 == 0)); then
            ((n /= 2))
        else
            ((n = 3 * n + 1))
        fi
        ((steps++))
    done
    echo "$steps"
}

# 10. Print the sum of the digits of the number $1, using a while loop with
# % and /. For 1234: 10 (Lesson 052)
digit_sum() {
    local n=$1 sum=0
    while ((n > 0)); do
        ((sum += n % 10))
        ((n /= 10))
    done
    echo "$sum"
}

# 11. Print the smallest power of 2 (1, 2, 4, 8, ...) that is greater than
# $1, using until. For 100: 128. For 128: 256 (Lesson 053)
power_above() {
    local p=1
    until ((p > $1)); do
        ((p *= 2))
    done
    echo "$p"
}

# 12. Print the first argument that is a negative number, then stop. Print
# nothing if there is none. (Lesson 054)
first_negative() {
    for n in "$@"; do
        if ((n < 0)); then
            echo "$n"
            break
        fi
    done
}

# 13. Print each argument on its own line, but skip empty ones. Use continue.
# (Lesson 054)
skip_empty() {
    for arg in "$@"; do
        [[ -z $arg ]] && continue
        echo "$arg"
    done
}

# 14. $1 is a target, and the other arguments are numbers. Print the first
# two numbers (in the order they are given, the first one earlier in the list)
# that add up to the target, as "a b". Print "none" if no pair does. For
# 7 1 3 4 6: "1 6" (Lesson 054)
find_pair() {
    local target=$1 found=""
    shift   # drop $1, so "$@" is the numbers (lesson 062)
    local i=0
    for a in "$@"; do
        ((i++))
        local j=0
        for b in "$@"; do
            ((j++))
            ((j <= i)) && continue
            if ((a + b == target)); then
                found="$a $b"
                break 2
            fi
        done
    done
    echo "${found:-none}"   # $found, or "none" if it is empty (lesson 063)
}

# 15. Read lines from stdin and print each one with its number in front:
# "1: text". Keep spaces and backslashes as they are, and do not lose a last
# line that has no newline. (Lesson 055)
number_lines() {
    local n=0 line
    while IFS= read -r line || [[ -n $line ]]; do
        ((n++))
        echo "$n: $line"
    done
}

# 16. Print how many lines stdin has, including a last line without a
# newline. Print 0 for empty input. (Lesson 055)
count_lines() {
    local n=0 line
    while IFS= read -r line || [[ -n $line ]]; do
        ((n++))
    done
    echo "$n"
}

# 17. Print the longest line on stdin, exactly as it is. If several are
# equally long, print the first of them. (Lesson 055)
longest_line() {
    local line longest=""
    while IFS= read -r line || [[ -n $line ]]; do
        ((${#line} > ${#longest})) && longest=$line
    done
    printf '%s\n' "$longest"
}

# 18. Each line on stdin is "name:age". Print "NAME is AGE" for each.
# (Lesson 055)
name_ages() {
    local name age
    while IFS=: read -r name age; do
        echo "$name is $age"
    done
}

# 19. Print all the arguments joined by commas, with no spaces added. For
# a "b c" d: "a,b c,d". Print an empty line for no arguments. (Lesson 056)
join_commas() {
    local out="" sep=""
    for arg; do
        out+="$sep$arg"
        sep=","
    done
    echo "$out"
}

# 20. Print the last argument. Print nothing if there are none. (Lesson 056)
last_arg() {
    local last
    for last; do :; done
    [[ $# -gt 0 ]] && printf '%s\n' "$last"
}

# 21. Print the longest argument (the first one, if several are as long).
# (Lesson 056)
longest_arg() {
    local longest=""
    for arg; do
        ((${#arg} > ${#longest})) && longest=$arg
    done
    echo "$longest"
}

# 22. Print the even numbers from 0 to 20 on one line, separated by spaces,
# with a single brace expansion. (Lesson 057)
evens() {
    echo {0..20..2}
}

# 23. Print the numbers from $1 to $2, one per line. Print nothing if $1 is
# greater than $2. (Lesson 057)
range() {
    for ((i = $1; i <= $2; i++)); do
        echo "$i"
    done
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
    total=0
    local n
    while read -r n; do
        ((total += n))
    done < <(numbers)
}

# 25. Show a select menu of the arguments, read a choice from stdin, and print
# the first item chosen that is on the menu, then stop. Ignore numbers that
# are not on the menu. If the input ends first, print nothing. (Lesson 059)
choose() {
    local item
    select item in "$@"; do
        if [[ -n $item ]]; then
            echo "$item"
            break
        fi
    done
}
