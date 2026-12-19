# Worked answers for quiz 9: Arrays
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# Several challenges work on a global array such as LIST or CONFIG. The tests
# create it before calling your function.

# 1. Set the global array COLORS to three elements: red, green and blue.
# (Lesson 087)
make_colors() {
    COLORS=(red green blue)
}

# 2. Print the number of arguments, counted by storing them in an array
# first. (Lesson 087)
count_items() {
    local items=("$@")
    echo "${#items[@]}"
}

# 3. Print the last argument. There is always at least one. (Lesson 087)
last_item() {
    local items=("$@")
    echo "${items[-1]}"
}

# 4. Append $1 as one new element to the end of the global array FRUITS.
# (Lesson 088)
add_fruit() {
    FRUITS+=("$1")
}

# 5. Print every argument inside square brackets, one per line: a "b c"
# gives [a] and [b c]. (Lesson 089)
bracket_each() {
    local items=("$@")
    printf '[%s]\n' "${items[@]}"
}

# 6. Print all arguments joined by commas, on one line: a "b c" gives a,b c.
# No arguments give an empty line. (Lesson 089)
join_commas() {
    local IFS=,
    echo "$*"
}

# 7. Succeed (status 0) if $1 is equal to one of the other arguments, and
# fail otherwise. contains "b c" a "b c" succeeds; contains b "b c" fails.
# (Lesson 089)
contains() {
    local wanted=$1 item
    shift
    for item in "$@"; do
        [[ $item == "$wanted" ]] && return 0
    done
    return 1
}

# 8. Print the indices of the global array SPARSE, separated by spaces. For
# SPARSE=([2]=a [5]=b): 2 5 (Lesson 090)
indices() {
    echo "${!SPARSE[@]}"
}

# 9. Print the arguments in reverse order, one per line. (Lesson 090)
reverse_args() {
    local items=("$@") i
    for ((i = ${#items[@]} - 1; i >= 0; i--)); do
        echo "${items[i]}"
    done
}

# 10. Print the position (from 0) of the first argument after $1 that equals
# $1, or -1 if there is none. index_of b a b c prints 1. (Lesson 090)
index_of() {
    local wanted=$1 i
    shift
    local items=("$@")
    for i in "${!items[@]}"; do
        if [[ ${items[i]} == "$wanted" ]]; then
            echo "$i"
            return
        fi
    done
    echo -1
}

# 11. Print every argument except the first and the last, one per line. With
# two arguments or fewer, print nothing. (Lesson 091)
middle() {
    (($# > 2)) || return 0
    printf '%s\n' "${@:2:$# - 2}"
}

# 12. Print the first $1 of the remaining arguments, one per line. If there
# are fewer than $1, print them all. first_n 2 a b c prints a and b.
# (Lesson 091)
first_n() {
    local n=$1
    shift
    local items=("$@")
    (($# > 0)) || return 0
    printf '%s\n' "${items[@]:0:n}"
}

# 13. Remove the element at index $1 from the global array LIST. The other
# elements keep their indices. (Lesson 092)
remove_index() {
    unset 'LIST[$1]'
}

# 14. Remove every empty element from the global array LIST, and renumber it
# so its indices are 0, 1, 2... (Lesson 092)
compact() {
    local kept=() item
    for item in "${LIST[@]}"; do
        [[ -n $item ]] && kept+=("$item")
    done
    LIST=("${kept[@]}")
}

# 15. Read every line of stdin into the global array LINES, one line per
# element, without the newlines. (Lesson 093)
read_lines() {
    mapfile -t LINES
}

# 16. Print the number of lines on stdin. (Lesson 093)
count_lines() {
    local lines
    mapfile -t lines
    echo "${#lines[@]}"
}

# 17. Print the longest argument. If several are the longest, print the
# first of them. (Lesson 094)
longest() {
    local best="" item
    for item in "$@"; do
        ((${#item} > ${#best})) && best=$item
    done
    echo "$best"
}

# 18. $1 is the name of an array of numbers. Print their sum. For nums=(1 2 3),
# sum_of nums prints 6. An empty array gives 0. (Lesson 094)
sum_of() {
    local -n numbers=$1
    local total=0 n
    for n in "${numbers[@]}"; do
        ((total += n))
    done
    echo "$total"
}

# 19. $1 is the name of an array. Append $2 to it. (Lesson 094)
append_to() {
    local -n array=$1
    array+=("$2")
}

# 20. Print the capital of the country $1, from this table: France Paris,
# Japan Tokyo, Peru Lima, New Zealand Wellington. For any other country print
# unknown. Use an associative array. (Lesson 095)
capital_of() {
    local -A capital=([France]=Paris [Japan]=Tokyo [Peru]=Lima ["New Zealand"]=Wellington)
    if [[ -v capital[$1] ]]; then
        echo "${capital[$1]}"
    else
        echo unknown
    fi
}

# 21. $1 is the name of an associative array. Succeed if it has the key $2
# (even with an empty value), and fail otherwise. (Lesson 095)
has_key() {
    local -n map=$1
    [[ -v map[$2] ]]
}

# 22. Print the arguments without repeats: each one only the first time it
# appears, in their original order, one per line. (Lesson 095)
unique() {
    local -A seen=()
    local item
    for item in "$@"; do
        if [[ ! -v seen[$item] ]]; then
            seen[$item]=1
            echo "$item"
        fi
    done
}

# 23. Print the number of entries in the global associative array CONFIG.
# (Lesson 095)
config_size() {
    echo "${#CONFIG[@]}"
}

# 24. Print every entry of the global associative array CONFIG as key=value,
# one per line, sorted by key. (Lesson 096)
print_config() {
    local keys key
    mapfile -t keys < <(printf '%s\n' "${!CONFIG[@]}" | LC_ALL=C sort)
    for key in "${keys[@]}"; do
        echo "$key=${CONFIG[$key]}"
    done
}

# 25. Count how many times each argument appears. Print "word count" lines,
# sorted by word: a b a gives "a 2" and "b 1". (Lesson 096)
count_words() {
    local -A count=()
    local word
    for word in "$@"; do
        ((count[$word]++))
    done
    for word in "${!count[@]}"; do
        echo "$word ${count[$word]}"
    done | LC_ALL=C sort
}

# 26. Set the global array SORTED to the arguments, which are numbers, sorted
# from smallest to largest. (Lesson 097)
sort_numbers() {
    mapfile -t SORTED < <(printf '%s\n' "$@" | sort -n)
}

# 27. Sort the global array NAMES in place, in byte order (LC_ALL=C).
# Elements may contain spaces. (Lesson 097)
sort_names() {
    mapfile -t NAMES < <(printf '%s\n' "${NAMES[@]}" | LC_ALL=C sort)
}
