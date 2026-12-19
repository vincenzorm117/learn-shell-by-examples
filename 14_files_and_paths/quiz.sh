# Quiz 14: Files and paths (lessons 147-155)
#
# Each challenge is a function. Replace each `todo` with your own code,
# then run: ./quiz 14
# Check just one challenge, such as number 3: ./quiz 14 3
# Worked answers: quiz_answers.sh, next to this file
#
# Every challenge runs in a fresh, empty folder. "Files in the current
# folder" means the files the test has just made there. File names may
# contain spaces, so quote every "$name".

# 1. Print the last part of the path $1, with parameter expansion.
# /home/ada/notes.txt gives notes.txt, and notes.txt gives notes.txt.
# (Lesson 147)
file_name() {
    todo
}

# 2. Print the extension of the file in path $1, without the dot. Print
# nothing if the file name has no extension. Dots in folder names do not
# count. a.tar.gz gives gz; my.dir/Makefile gives nothing. (Lesson 147)
extension() {
    todo
}

# 3. Print the path $1 without the extension of its file name. Dots in
# folder names stay. report.v2.txt gives report.v2; my.dir/notes gives
# my.dir/notes. (Lesson 147)
strip_extension() {
    todo
}

# 4. Print how many files ending in .txt are in the current folder: 0 if
# there are none. (Lesson 148)
count_txt() {
    todo
}

# 5. Print the names of the hidden files and folders (those starting with a
# dot) in the current folder, one per line, in glob order. Print nothing if
# there are none, and never print . or .. (Lesson 148)
hidden_names() {
    todo
}

# 6. Print how many files ending in .sh are in the current folder and all its
# subfolders. (Lesson 149)
count_scripts() {
    todo
}

# 7. Print, one per line in glob order, the names in the current folder that
# do NOT end in .$1. With $1 = tmp, keep everything but *.tmp. Use !( ) in
# a [[ ]] test. (Lesson 150)
all_but() {
    todo
}

# 8. Succeed if $1 is a whole number: digits, perhaps after one - or +. Fail
# for anything else, including an empty string. Use an extended pattern.
# (Lesson 150)
is_whole_number() {
    todo
}

# 9. Print the size of the file $1 in bytes: just the number, no spaces.
# (Lesson 152)
size_of() {
    todo
}

# 10. Print the total size in bytes of all regular files in the current
# folder and its subfolders, whose names may hold spaces or newlines. 0 if
# there are none. (Lesson 152)
total_size() {
    todo
}

# 11. Print whichever of the files $1 and $2 was changed more recently. If
# neither is newer, print $1. (Lesson 152)
newest() {
    todo
}

# 12. Like cmp -s: exit 0 if the files $1 and $2 hold exactly the same
# bytes, 1 if they differ, 2 if either one is missing. Print nothing.
# (Lesson 153)
same_content() {
    todo
}

# 13. Move file $1 to $2, but only if $2 does not exist. If it does, leave
# both alone, print "exists: $2" on stderr, and return 1. (Lesson 154)
safe_move() {
    todo
}

# 14. Write stdin to the file $1 atomically: write a temporary file in the
# same folder, then mv it into place. Leave no temporary file behind.
# (Lesson 154)
write_atomically() {
    todo
}

# 15. Make an empty file named $1 that only its owner may read and write
# (mode 600, -rw-------), whatever the umask is. (Lesson 155)
private_file() {
    todo
}

# 16. Print, one per line in glob order, the regular files in the current
# folder that you may execute. Skip folders. (Lesson 155)
executables() {
    todo
}
