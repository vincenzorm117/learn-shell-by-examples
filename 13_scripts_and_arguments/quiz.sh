# Quiz 13: Scripts and arguments (lessons 137-146)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 13
# Check just one challenge, such as number 3: ./quiz 13 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a function that handles its "$@" the way a script would.
# Use return, not exit, for the status. Inside a function that uses getopts,
# write `local OPTIND`, or a second call starts where the first one stopped.

# 1. Print how many arguments there are. (Lesson 137)
count_args() {
    todo
}

# 2. Print the last argument. With no arguments, print nothing.
# (Lesson 137)
last_arg() {
    todo
}

# 3. Print every argument in square brackets, all on one line, separated by
# spaces: for a "b c" print: [a] [b c]  With no arguments, print an empty
# line. (Lesson 137)
bracketed() {
    todo
}

# 4. Print the 1st, 3rd, 5th... arguments, one per line. (Lesson 138)
every_other() {
    todo
}

# 5. The arguments come in pairs: a key, then its value. Print "key=value"
# for each pair, one per line. If the number of arguments is odd, print
# only "error: odd number of arguments" to stderr and return 2.
# (Lesson 138)
pairs() {
    todo
}

# 6. Accept the flags -a, -b and -c, in any order and combination (-ac
# too), followed by other arguments. Print which flags were given, then the
# other arguments, one per line:
#   flags -c -a x y   prints   a=yes b=no c=yes, then x, then y
# An unknown flag: return 2 (any message is fine). (Lesson 139)
flags() {
    todo
}

# 7. Accept -n COUNT (default 10), then file names. Print the count, then
# each file name on its own line. Errors, printed to stderr, with status 2:
#   -n with a value that is not a whole number, or with no value at all:
#     error: -n needs a number
#   any other option, such as -q:   error: unknown option -q
# (Lesson 140)
head_args() {
    todo
}

# 8. Accept --verbose, and --name VALUE or --name=VALUE, anywhere, and --
# to end the options. Print "name=NAME verbose=yes" (or no; the name is
# "none" if not given), then the other arguments, one per line. Errors, to
# stderr, with status 2:
#   --name at the end, with no value:   error: --name needs a value
#   any other word starting with -:     error: unknown option: --colour
# (Lesson 141)
long_opts() {
    todo
}

# 9. Print the arguments before the first -- and those after it, as two
# lines: "before: a b" and "after: c -d". Without a --, everything is
# "before" and the after line is "after: " (with nothing after the space).
# (Lesson 141)
split_dashes() {
    todo
}

# 10. A command that is used as: copy SRC DEST. With -h or --help as the
# first argument, print "usage: copy SRC DEST" to stdout and return 0.
# Unless there are exactly two arguments, print the same line to stderr and
# return 2. Otherwise print "copying SRC to DEST". (Lesson 142)
copy() {
    todo
}

# 11. Print the total number of lines in all the files named as arguments,
# or in stdin if there are none. Print just the number. (Lesson 143)
count_input_lines() {
    todo
}

# 12. Print the longest line in the files named as arguments, or in stdin if
# there are none. If several are equally long, print the first. (Lesson 143)
longest_line() {
    todo
}

# 13. $1 is the path of a file, relative or absolute. Print the full path of
# the folder it is in, starting with /. Do not change the current folder.
# (Lesson 144)
folder_of() {
    todo
}

# --- given ---
# Used by challenge 14: handles `notes add`. Call it from your notes.
notes_add() {
    if (($# == 0)); then
        echo "error: add needs text" >&2
        return 2
    fi
    echo "added: $*"
}
# --- end given ---

# 14. A small tool with subcommands, written with a main-style dispatch:
#   notes add TEXT...   prints "added: TEXT" (all the words, with spaces)
#   notes help          prints "usage: notes add TEXT... | notes help"
# Errors, to stderr, with status 2: with no command, print the usage line;
# for add with no text, print "error: add needs text"; for an unknown
# command, print "error: unknown command: NAME". (Lesson 145)
notes() {
    todo
}

# 15. Print the value of a setting. $1 is a config file of key=value lines
# (lines starting with # are comments), $2 is the key and $3 the default.
# Print the value of the environment variable APP_KEY (the key in capitals,
# so APP_COLOR for color) if it is set; else the value in the file; else the
# default. The file may not exist. Do not run the file with source.
# (Lesson 146)
get_setting() {
    todo
}
