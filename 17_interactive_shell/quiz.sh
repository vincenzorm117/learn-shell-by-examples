# Quiz 17: The interactive shell (lessons 171-176)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 17
# Check just one challenge, such as number 3: ./quiz 17 3
# Worked answers: quiz_answers.sh, next to this file

# 1. Print what kind of command the name $1 is: alias, keyword, function,
# builtin or file. Print "not found" if it is none of these. (Lesson 171)
kind_of() {
    todo
}

# 2. Succeed if a program or command named $1 can be run, fail if not. Print
# nothing. (Lesson 171)
have() {
    todo
}

# 3. Search the folders in $PATH yourself, in order, without type, which or
# command -v. Print the full path of the first executable file named $1, or
# return 1 if there is none. (Lesson 171)
find_in_path() {
    todo
}

# 4. Add the folder $1 to the front of PATH, unless it is already one of the
# folders in PATH. Then the PATH stays as it was. (Lesson 171)
path_prepend() {
    todo
}

# 5. Succeed if $1 is the name of an alias, fail if not. (Lesson 172)
is_alias() {
    todo
}

# 6. Print "interactive" if the shell running this is interactive, and
# "script" if not. (Lesson 173)
shell_mode() {
    todo
}

# 7. Print what the prompt string $1 would look like, with its escapes
# expanded. In a folder named "my proj", 'in \W> ' prints "in my proj> ".
# (Lesson 174)
show_prompt() {
    todo
}

# 8. Print, one per line, the words in "${@:2}" that start with $1, in the
# given order. complete_from st start stop restart prints start and stop.
# (Lesson 176)
complete_from() {
    todo
}

# 9. A completion function for a command `todo` that has the subcommands add,
# done and list. When the word being completed is the first argument,
# set COMPREPLY to the subcommands that start with it. For the second
# argument of `done`, offer the numbers 1, 2 and 3 that match. Otherwise
# set COMPREPLY to an empty array. (Lesson 176)
_todo_complete() {
    todo
}
