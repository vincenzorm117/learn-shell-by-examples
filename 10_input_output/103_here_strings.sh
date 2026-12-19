#!/usr/bin/env bash
# 103: Here-strings
#
# command <<<"text" feeds one string to a command's stdin, with a newline
# added at the end. It is shorter than echo "text" | command, and unlike a
# pipe it does not run the command in a subshell, so read can set variables.
#
# Run: ./run 103

tr a-z A-Z <<<"hello"                  # HELLO

read -r first second <<<"one two three"
echo "$first | $second"                # one | two three

line="ada:36"
IFS=: read -r name age <<<"$line"
echo "$name is $age"                   # ada is 36

grep -c '' <<<""                       # 1: even an empty string becomes one (empty) line

echo "one two" | read -r a b           # read runs in a subshell...
echo "a is [$a]"                       # a is []: ...so its variables are lost

# TRY IT: count the words of a sentence with wc -w <<<"$sentence".
