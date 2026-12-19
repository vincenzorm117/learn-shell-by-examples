# Worked answers for quiz 2: Variables
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# Many challenges set or read a *global* variable: one the test sets before
# calling your function, or reads after it returns. A plain name=value inside
# a function sets a global, so you need nothing special for that.

# 1. Set the variable name to: Ada (Lesson 009)
set_name() {
    name=Ada
}

# 2. Set the variable greeting to: Hello there (Lesson 009)
set_greeting() {
    greeting="Hello there"
}

# 3. Store the first argument, $1, in the variable saved. (Lesson 009)
save_arg() {
    saved=$1
}

# 4. This line was meant to store "hello world" in msg, but it fails with
# "world: command not found". Fix it.
#     msg=hello world
# (Lesson 009)
fix_spaces() {
    msg="hello world"
}

# 5. Swap the values of the variables a and b. If a is 1 and b is 2, then
# afterwards a is 2 and b is 1. (Lesson 009)
swap() {
    tmp=$a
    a=$b
    b=$tmp
}

# 6. Print the variable base, an underscore, then the variable version. For
# base=report and version=2: report_2 (Lesson 010)
versioned_name() {
    echo "${base}_${version}"
}

# 7. Print the variable item with an s added. For item=apple: apples
# (Lesson 010)
plural() {
    echo "${item}s"
}

# 8. Print the variable color, or "none" if it is unset or empty. (Lesson 011)
color_or_none() {
    echo "${color:-none}"
}

# 9. Print "yes" if the variable flag is set, even if it is empty, and "no" if
# it is not set at all. (Lesson 011)
is_flag_set() {
    if [[ -v flag ]]; then
        echo yes
    else
        echo no
    fi
}

# 10. Remove the variable secret completely. (Lesson 011)
forget() {
    unset secret
}

# 11. Make the variable secret empty, but keep it set. (Lesson 011)
make_empty() {
    secret=
}

# 12. If the variable port is unset or empty, set it to 8080. Otherwise leave
# it as it is. (Lesson 011)
default_port() {
    port=${port:-8080}
}

# 13. Make a read-only variable VERSION holding 1.0. (Lesson 012)
lock_version() {
    readonly VERSION=1.0
}

# 14. Set the variable APP_MODE to "test", and export it so that programs
# started later can see it. (Lesson 013)
export_mode() {
    export APP_MODE=test
}

# 15. The variable level is already set. Export it, without changing its
# value. (Lesson 013)
export_level() {
    export level
}

# 16. Run printenv GREETING so that it prints "hi", by giving GREETING the
# value hi for that one command only. Afterwards GREETING must not be set.
# (Lesson 014)
greet_once() {
    GREETING=hi printenv GREETING
}

# 17. Run the command given as arguments ("$@"), with MODE=fast in its
# environment only. For `with_fast_mode printenv MODE` it prints: fast
# (Lesson 014)
with_fast_mode() {
    MODE=fast "$@"
}

# 18. Print the process id of the shell. (Lesson 015)
my_pid() {
    echo "$$"
}

# 19. Print the current folder, using a variable rather than a command.
# (Lesson 015)
where_am_i() {
    echo "$PWD"
}

# 20. Print the path of notes.txt in the home folder. If home is /home/ada,
# print: /home/ada/notes.txt (Lesson 015)
home_notes() {
    echo "$HOME/notes.txt"
}

# 21. The variable total was declared with declare -i. Set it to the sum of
# $1 and $2 by assigning the text "$1+$2", and let declare -i do the sum.
# (Lesson 016)
sum_into_total() {
    total="$1+$2"
}

# 22. total was declared with declare -i. Add $1 to it, using +=.
# (Lesson 016)
add_to_total() {
    total+=$1
}

# 23. sentence is a plain variable. Add a space and then $1 to the end of it,
# using +=. "hello" and world give "hello world". (Lesson 016)
append_word() {
    sentence+=" $1"
}

# 24. Store $1 in a variable called path, in lowercase. The command search
# path, PATH, must not change. (Lesson 017)
save_path() {
    path=$1
}

# 25. Print the environment variable EDITOR, or "vi" if it is unset or
# empty. (Lessons 011 and 013)
editor_or_vi() {
    echo "${EDITOR:-vi}"
}
