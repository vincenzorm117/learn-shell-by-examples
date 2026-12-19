# Worked answers for quiz 18: Zsh
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# This quiz is written in zsh: ./quiz 18 runs each function in a fresh zsh,
# with zsh's default options. Use zsh's own ways where you can, such as
# $arr[1], ${=var}, glob qualifiers and expansion flags.

# 1. Print the first and the last argument on one line, separated by a space.
# For a b c: "a c". For a single argument x: "x x". (Lesson 178)
first_and_last() {
    local args=("$@")
    print -r -- "$args[1] $args[-1]"
}

# 2. $1 is a number N. Print the Nth of the remaining arguments, counting from
# 1. For 2 apple banana cherry: "banana". (Lesson 178)
nth_item() {
    local n=$1
    shift
    local items=("$@")
    print -r -- "$items[$n]"
}

# 3. Print the arguments from the second to the second-last, on one line,
# separated by spaces. For a b c d: "b c". For only two arguments, print an
# empty line. (Lesson 178)
middle() {
    local args=("$@")
    print -r -- "$args[2,-2]"
}

# 4. $1 is a sentence. Print each of its words on its own line, with extra
# spaces ignored. For "to be  or": to, be, or. (Lesson 179)
words_of() {
    print -rl -- ${=1}
}

# 5. $1 is a sentence. Print how many words it has. For "  a b  c ": 3.
# (Lesson 179)
count_words() {
    local words=(${=1})
    print $#words
}

# 6. Print $1 in upper case. For "Hello there": HELLO THERE. (Lesson 181)
shout() {
    print -r -- ${(U)1}
}

# 7. $1 is a line of comma-separated fields. Print each field in brackets,
# one per line, keeping empty fields. For "a,,b": [a], [], [b]. (Lesson 181)
csv_fields() {
    local field
    for field in "${(@s:,:)1}"; do
        print -r -- "[$field]"
    done
}

# 8. Join the arguments with ", " and print the result. For a b c: "a, b, c".
# (Lesson 181)
join_commas() {
    print -r -- ${(j:, :)@}
}

# 9. Print the arguments sorted as numbers, smallest first, on one line.
# For 10 9 100: "9 10 100". (Lesson 181)
sort_numbers() {
    print -r -- ${(on)@}
}

# 10. Print the arguments once each, in the order they first appear, on one
# line. For b a b c a: "b a c". (Lesson 181)
unique_args() {
    print -r -- ${(u)@}
}

# 11. $1 is a file path. Print four lines: its file name, its folder, the path
# without the extension, and the extension. For /tmp/notes/a.txt:
# a.txt, /tmp/notes, /tmp/notes/a, txt. (Lesson 181)
path_parts() {
    print -rl -- ${1:t} ${1:h} ${1:r} ${1:e}
}

# 12. $1 is a file name, $2 a new extension. Print the name with its last
# extension replaced. For report.txt md: report.md. For a.tar.gz bz2:
# a.tar.bz2. (Lesson 181)
change_extension() {
    print -r -- "${1:r}.$2"
}

# 13. Print the names of the folders in the current folder, sorted, one per
# line. Print nothing if there are none (and do not fail). (Lesson 180)
list_folders() {
    print -rl -- *(/N)
}

# 14. $1 is a number N. Print the names of the N most recently modified plain
# files in the current folder, newest first, one per line. (Lesson 180)
newest_files() {
    print -rl -- *(.Nom[1,$1])
}

# 15. Print how many plain files in the current folder have the extension $1.
# For txt, with a.txt and b.txt there: 2. With none: 0. (Lesson 180)
count_with_extension() {
    local files=( *.$1(.N) )
    print $#files
}

# 16. Count how often each argument appears. Print one line per distinct
# argument, "word count", sorted by word. For b a b: "a 1" then "b 2".
# (Lesson 182)
tally() {
    local -A counts
    local word
    for word in "$@"; do
        (( counts[$word]++ ))
    done
    for word in ${(ko)counts}; do
        print -r -- "$word $counts[$word]"
    done
}

# 17. $1 is a key; the other arguments are key=value pairs. Print the value
# for the key. If it is not there, print nothing and return status 1.
# For b a=1 b=2: 2. (Lesson 182)
lookup() {
    local key=$1 pair
    local -A map
    shift
    for pair in "$@"; do
        map[${pair%%=*}]=${pair#*=}
    done
    (( ${+map[$key]} )) || return 1
    print -r -- $map[$key]
}

# 18. $1 is a sentence. Inside the function, turn on the sh_word_split option
# only for this function (setopt localoptions ...), then print how many
# words $1 splits into when written unquoted, as plain $1. For "a b c": 3.
# (Lesson 183)
split_like_bash() {
    setopt localoptions sh_word_split
    set -- $1
    print $#
}
