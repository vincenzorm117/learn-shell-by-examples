# Quiz 19: Programs (lessons 185-190)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 19
# Check just one challenge, such as number 3: ./quiz 19 3
# Worked answers: quiz_answers.sh, next to this file
#
# These challenges are bigger: each is a small program in one function, and
# each is checked with several inputs. Use local for your variables. Do not
# call exit: return a status instead, or the test stops with it.

# 1. Split the CSV line $1 into fields and print each one in brackets, one per
# line. Fields are separated by commas. A field may be wrapped in double
# quotes; then it can contain commas, and two double quotes ("") inside it
# stand for one. For: a,"b, c","say ""hi""",
# print: [a], [b, c], [say "hi"], [] (four lines). (Lesson 186)
parse_csv_line() {
    todo
}

# 2. A small command with getopts: greet_cli [-u] [-n COUNT] [-g GREETING] NAME
# prints "GREETING, NAME!" COUNT times (default: Hello, once). -u prints it
# in upper case. On a mistake, print nothing on stdout and return 2: for an
# unknown option, a missing NAME or more than one NAME, print on stderr:
#   usage: greet_cli [-u] [-n count] [-g greeting] name
# and when COUNT is not a whole number of 1 or more, print on stderr:
#   greet_cli: -n needs a number
# Hint: start with `local OPTIND`, so it works when called again. (Lesson 185)
greet_cli() {
    todo
}

# 3. Read text on stdin and print the $1 most common words (3 if $1 is not
# given), one per line as "COUNT WORD", most common first; words with the same
# count in alphabetical order. A word is a run of the letters a-z, compared in
# lower case: "It's" is the two words "it" and "s". Print nothing for empty
# input. (Lesson 185)
top_words() {
    todo
}

# 4. Rotate the copies of the file $1 in the current folder, keeping $2 of
# them: delete $1.$2 if it exists, rename $1.N to $1.N+1 for N from $2-1 down
# to 1 (where they exist), then copy $1 to $1.1. The file $1 itself stays.
# If $1 does not exist, print on stderr "rotate_backups: no such file: $1"
# and return 1, changing nothing. (Lesson 188)
rotate_backups() {
    todo
}

# 5. Read the setting named $2 from the config file $1, and print its value.
# Lines look like "key = value". Spaces around the key and the value do not
# count, and a value may contain = signs. Blank lines and lines starting with
# # (perhaps after spaces) are ignored. If a key is set twice, the last one
# wins. If the key is not there, print nothing and return 1. If the file
# cannot be read, return 2. (Lesson 187)
read_config() {
    todo
}

# 6. retry N COMMAND [ARGS...]: run the command up to N times, until it
# succeeds. After each failed attempt, print "attempt K failed" on stderr
# (K counts from 1). Return 0 as soon as it succeeds, or, if all N attempts
# fail, the status of the last one. (Lesson 190)
retry() {
    todo
}

# 7. Tidy the current folder: move each file (not folders, not hidden files)
# into a folder named after its extension in lower case, or "other" if its
# name has no dot. Create the folders as needed. Print "NAME -> FOLDER/" for
# each file moved, in the order the shell's * lists them. If the target
# already exists, leave the file where it is and print "skip: NAME" on stderr.
# (Lesson 189)
organize_here() {
    todo
}
