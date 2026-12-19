#!/usr/bin/env bash
# 101: Here-documents
#
# A here-document feeds several lines of text to a command's stdin, written
# right in the script. Everything up to a line holding only the end word
# (EOF is the custom) is the text. Variables and $( ) inside it are expanded,
# just as in double quotes.
#
# Run: ./run 101

name="Ada"
cat <<EOF
Hello, $name.
Six times seven is $((6 * 7)).
Lines keep    their spacing.
EOF

# Writing a whole file at once.
dir=$(mktemp -d)
cat >"$dir/config.ini" <<EOF
[user]
name = $name
EOF
cat "$dir/config.ini"
rm -rf "$dir"

# Into a variable, by catching cat's output.
message=$(
    cat <<EOF
Dear $name,
welcome.
EOF
)
echo "$message"

#   EOF   # PITFALL: an end word with spaces before it is not seen: the text runs to the end of the file, with a warning

# TRY IT: feed a here-document to sort instead of cat.
