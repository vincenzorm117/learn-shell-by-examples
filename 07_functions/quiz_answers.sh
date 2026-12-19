# Worked answers for quiz 7: Functions
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Print "Hello, NAME!" for the name in $1. (Lesson 061)
greet() {
    echo "Hello, $1!"
}

# 2. Print how many arguments were given. (Lesson 061)
arg_count() {
    echo "$#"
}

# 3. Print the second argument. Print an empty line if there is none.
# (Lesson 061)
second() {
    echo "$2"
}

# 4. Print the first two arguments the other way round, with a space between.
# For a b: "b a" (Lesson 061)
swap() {
    echo "$2 $1"
}

# 5. Call the given `count` with every argument except the first, passed on
# unchanged, so that its output is what yours prints. (Lesson 062)
# --- given ---
count() {
    echo "$# argument(s)"
}
# --- end given ---
count_rest() {
    shift
    count "$@"
}

# 6. $1 is a label. Print "LABEL: ITEM" for each of the other arguments.
# For fruit apple pear: "fruit: apple" and "fruit: pear" (Lesson 062)
tag() {
    local label=$1
    shift
    for item in "$@"; do
        echo "$label: $item"
    done
}

# 7. The arguments come in pairs: a key, then its value. Print "key=value"
# for each pair, one per line. For a 1 b 2: "a=1" and "b=2" (Lesson 062)
pairs() {
    while (($# >= 2)); do
        echo "$1=$2"
        shift 2
    done
}

# 8. Print "Hello, NAME!", where NAME is $1, or "world" when $1 is missing
# or empty. (Lesson 063)
greet_default() {
    echo "Hello, ${1:-world}!"
}

# 9. Print the word $1 repeated $2 times on one line, with spaces between.
# If $2 is missing, repeat it 3 times. For hip 2: "hip hip" (Lesson 063)
repeat_word() {
    local times=${2:-3} out=$1
    for ((i = 1; i < times; i++)); do
        out+=" $1"
    done
    echo "$out"
}

# 10. Set the global variable `color` to "blue", but only if it is unset or
# empty. Use :=. (Lesson 063)
default_color() {
    : "${color:=blue}"
}

# 11. Succeed if the number $1 is greater than 0, fail otherwise. Print
# nothing. (Lesson 064)
is_positive() {
    (($1 > 0))
}

# 12. Check that $1 is a port number. Return 0 if it is a whole number from 1
# to 65535, 1 if it is a whole number out of that range, and 2 if it is not a
# whole number (made only of digits) at all. Print nothing. (Lesson 064)
valid_port() {
    [[ -z $1 || $1 == *[!0-9]* ]] && return 2
    ((10#$1 >= 1 && 10#$1 <= 65535)) || return 1
    return 0
}

# 13. Print the sum of all the arguments. Use local variables: the caller's
# variables called total, n and arg must not change. (Lesson 065)
sum_args() {
    local total=0 arg
    for arg in "$@"; do
        ((total += arg))
    done
    echo "$total"
}

# 14. Call the given `show_mode` so that it prints "mode: $1", without
# changing the global variable `mode`. (Lesson 065)
# --- given ---
show_mode() {
    echo "mode: $mode"
}
# --- end given ---
with_mode() {
    local mode=$1
    show_mode
}

# 15. Print the number $1 times 4. Get there by calling the given `double`
# twice, capturing its output with $( ). (Lesson 066)
# --- given ---
double() {
    echo $(($1 * 2))
}
# --- end given ---
quadruple() {
    local twice
    twice=$(double "$1")
    double "$twice"
}

# 16. Print the initials of the arguments, using the given `first_char`. For
# Grace Brewster Hopper: "GBH" (Lesson 066)
# --- given ---
first_char() {
    echo "${1:0:1}"
}
# --- end given ---
initials() {
    local out="" word
    for word in "$@"; do
        out+=$(first_char "$word")
    done
    echo "$out"
}

# 17. Print $1 divided by $2 (whole numbers). If $2 is 0, print "division by
# zero" on stderr, nothing on stdout, and return 1. (Lesson 066)
safe_div() {
    if (($2 == 0)); then
        echo "division by zero" >&2
        return 1
    fi
    echo $(($1 / $2))
}

# 18. Print "N items" where N is what `safe_div $1 $2` prints, or "no
# result" if safe_div fails. Use the status of the assignment. (Lesson 066)
share() {
    local n
    if n=$(safe_div "$1" "$2" 2>/dev/null); then
        echo "$n items"
    else
        echo "no result"
    fi
}

# 19. Set the variable whose name is $1 to the value $2, using a nameref.
# (Lesson 067)
set_to() {
    local -n target=$1
    target=$2
}

# 20. Add 1 to the number in the variable whose name is $1. (Lesson 067)
increment() {
    local -n number=$1
    ((number++))
}

# 21. $1 and $2 are variable names; the other arguments are numbers (at least
# one). Set the first variable to the smallest number and the second to the
# largest. (Lesson 067)
min_max() {
    local -n min_ref=$1 max_ref=$2
    shift 2
    min_ref=$1
    max_ref=$1
    local n
    for n in "$@"; do
        ((n < min_ref)) && min_ref=$n
        ((n > max_ref)) && max_ref=$n
    done
}

# 22. Print the factorial of $1 (1 * 2 * ... * $1, and 1 for 0), using
# recursion: the function calls itself. (Lesson 068)
factorial() {
    if (($1 <= 1)); then
        echo 1
    else
        local rest
        rest=$(factorial $(($1 - 1)))
        echo $(($1 * rest))
    fi
}

# 23. Print $1 to the power $2 ($2 is 0 or more), using recursion. (Lesson 068)
power() {
    if (($2 == 0)); then
        echo 1
    else
        echo $(($1 * $(power "$1" $(($2 - 1)))))
    fi
}

# 24. Print the numbers from $1 down to 1, one per line, then "liftoff". Use
# recursion, not a loop. For 0, print only "liftoff". (Lesson 068)
countdown() {
    if (($1 <= 0)); then
        echo liftoff
        return
    fi
    echo "$1"
    countdown $(($1 - 1))
}

# 25. Print "[CALLER] MESSAGE": CALLER is the name of the function that called
# log_msg, and MESSAGE is all the arguments. (Lesson 069)
log_msg() {
    echo "[${FUNCNAME[1]}] $*"
}

# 26. Read lines from stdin and print each one in capitals. (Lesson 070)
shout_lines() {
    local line
    while IFS= read -r line; do
        echo "${line^^}"
    done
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
    report >"$1"
}

# 28. Load the file at the path $1 with source, then call the function
# `hello` it defines. (Lesson 071)
load_and_hello() {
    source "$1"
    hello
}
