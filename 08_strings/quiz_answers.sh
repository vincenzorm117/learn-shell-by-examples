# Worked answers for quiz 8: Strings
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# Try to solve these with parameter expansions and builtins, without calling
# sed, cut, tr or awk.

# 1. Print the number of characters in $1. "hello" gives 5. (Lesson 072)
str_length() {
    echo "${#1}"
}

# 2. Print the first character of $1, or an empty line if $1 is empty.
# (Lesson 073)
first_char() {
    echo "${1:0:1}"
}

# 3. Print the last $2 characters of $1. $2 is never more than the length of
# $1. For hello 3: llo (Lesson 073)
last_n() {
    echo "${1: -$2}"
}

# 4. Print $1 without its first and last characters. $1 has at least two
# characters. "[hi]" gives hi, and "ab" an empty line. (Lesson 073)
strip_ends() {
    echo "${1:1:-1}"
}

# 5. Print "Hello, NAME!" using $1 as the name, or "Hello, world!" if $1 is
# missing or empty. (Lesson 074)
greet() {
    echo "Hello, ${1:-world}!"
}

# 6. Print the value of the variable PORT. If PORT is unset, print 8080. If it
# is set but empty, print an empty line. (Lesson 074)
port_or_default() {
    echo "${PORT-8080}"
}

# 7. If the global variable COLOR is unset or empty, set it to blue. Otherwise
# leave it alone. Print nothing. (Lesson 075)
default_color() {
    : "${COLOR:=blue}"
}

# 8. Print --verbose if $1 is not empty, and an empty line otherwise.
# (Lesson 075)
verbose_flag() {
    echo "${1:+--verbose}"
}

# 9. Print the file name part of the path $1: everything after the last /.
# /a/b/c.txt gives c.txt, and a name with no / is printed as it is.
# (Lesson 076)
file_name() {
    echo "${1##*/}"
}

# 10. Print the folder part of the path $1: everything before the last /.
# /a/b/c.txt gives /a/b. $1 always has a / somewhere after its first
# character. (Lesson 076)
folder_name() {
    echo "${1%/*}"
}

# 11. Print the extension of the file name $1, without the dot: photo.jpg
# gives jpg, archive.tar.gz gives gz. A name with no dot has no extension:
# print an empty line. (Lesson 076)
extension() {
    if [[ $1 == *.* ]]; then
        echo "${1##*.}"
    else
        echo ""
    fi
}

# 12. Print the file name $1 without its last extension: archive.tar.gz gives
# archive.tar, and README stays README. (Lesson 076)
strip_extension() {
    echo "${1%.*}"
}

# 13. Print the version $1 without a leading v: v1.2 gives 1.2, and 1.2 stays
# 1.2. (Lesson 076)
strip_v() {
    echo "${1#v}"
}

# 14. Print $1 with every space replaced by an underscore. "a b  c" gives
# a_b__c. (Lesson 077)
underscores() {
    echo "${1// /_}"
}

# 15. Print $1 with the first occurrence of the text $2 replaced by $3. $2 is
# plain text, not a pattern: replace_first 'a*b*c' '*' x gives axb*c.
# (Lesson 077)
replace_first() {
    echo "${1/"$2"/"$3"}"
}

# 16. Print $1 with all digits removed. a1b22c gives abc. (Lesson 077)
no_digits() {
    echo "${1//[0-9]/}"
}

# 17. Print $1 in upper case. (Lesson 078)
upper() {
    echo "${1^^}"
}

# 18. Print $1 with its first character in upper case and the rest in lower
# case. "hELLO wORLD" gives "Hello world". (Lesson 078)
capitalize() {
    local lower=${1,,}
    echo "${lower^}"
}

# 19. Succeed (status 0) if $1 and $2 are equal when case is ignored, and fail
# otherwise. Print nothing. (Lesson 078)
same_ignoring_case() {
    [[ ${1,,} == "${2,,}" ]]
}

# 20. $1 is the name of a variable. Print that variable's value.
# For FRUIT=apple, value_of FRUIT prints apple. (Lesson 079)
value_of() {
    echo "${!1}"
}

# 21. Print the names of all variables that start with conf_, one per line,
# in sorted order. Print nothing if there are none. (Lesson 079)
conf_names() {
    local name
    for name in "${!conf_@}"; do
        echo "$name"
    done
}

# 22. Set the global variable PADDED to the number $1 padded with zeros to 4
# digits, using printf -v. 42 gives 0042. Print nothing. (Lesson 080)
pad4() {
    printf -v PADDED '%04d' "$1"
}

# 23. Set the variable whose name is $1 to the value $2. Print nothing.
# set_var greeting "hi there" makes $greeting hold "hi there". (Lesson 080)
set_var() {
    printf -v "$1" '%s' "$2"
}

# 24. $1 is a line of comma-separated fields. Print field number $2, counting
# from 1. For "a,b,c" 2: b. An empty field prints an empty line. (Lesson 081)
field() {
    local fields
    IFS=, read -ra fields <<<"$1"
    echo "${fields[$2 - 1]}"
}

# 25. Print how many comma-separated fields $1 has. "a,b,c" has 3, "a,,c"
# also has 3, and an empty string has 0. (Lesson 081)
count_fields() {
    local fields
    IFS=, read -ra fields <<<"$1"
    echo "${#fields[@]}"
}

# 26. $1 should be a date like 2024-03-15. Print it as 15/03/2024. If $1 is
# not exactly in that form (4 digits, dash, 2 digits, dash, 2 digits), print
# nothing and fail with status 1. (Lesson 082)
reformat_date() {
    local re='^([0-9]{4})-([0-9]{2})-([0-9]{2})$'
    [[ $1 =~ $re ]] || return 1
    echo "${BASH_REMATCH[3]}/${BASH_REMATCH[2]}/${BASH_REMATCH[1]}"
}

# 27. Succeed if $1 is a valid variable name: a letter or _, then letters,
# digits or _. Fail otherwise, also for an empty string. (Lesson 082)
is_identifier() {
    local re='^[A-Za-z_][A-Za-z0-9_]*$'
    [[ $1 =~ $re ]]
}

# 28. Print $1 without the whitespace (spaces, tabs, newlines) at its start
# and end. "  hi there  " gives "hi there". (Lesson 083)
trim() {
    local s=$1 cut
    cut=${s%%[![:space:]]*}
    s=${s#"$cut"}
    cut=${s##*[![:space:]]}
    s=${s%"$cut"}
    echo "$s"
}

# 29. Print the string $1 repeated $2 times, on one line. "ab" 3 gives ababab,
# and a count of 0 gives an empty line. (Lesson 084)
repeat() {
    local out="" i
    for ((i = 0; i < $2; i++)); do
        out+=$1
    done
    echo "$out"
}

# 30. Print $1, then on the next line as many = as $1 has characters.
# "Title" gives Title and =====. (Lesson 084)
underline() {
    local line
    printf -v line '%*s' "${#1}" ''
    echo "$1"
    echo "${line// /=}"
}

# 31. Print $1 backwards. "hello" gives olleh. (Lesson 085)
reverse() {
    local out="" i
    for ((i = ${#1} - 1; i >= 0; i--)); do
        out+=${1:i:1}
    done
    echo "$out"
}

# 32. Print how many times the character $2 appears in $1. For mississippi s:
# 4. $2 may be any character, even * or ?. (Lesson 085)
count_char() {
    local count=0 i
    for ((i = 0; i < ${#1}; i++)); do
        [[ ${1:i:1} == "$2" ]] && ((count++))
    done
    echo "$count"
}

# 33. Print all arguments sorted in byte order (upper case before lower
# case), one per line. pear Apple banana gives Apple, banana, pear.
# (Lesson 086)
sort_words() {
    printf '%s\n' "$@" | LC_ALL=C sort
}

# 34. Print whichever of $1 and $2 sorts first in a [[ ]] comparison. If they
# are equal, print it once. (Lesson 086)
first_in_order() {
    if [[ $2 < $1 ]]; then
        echo "$2"
    else
        echo "$1"
    fi
}
