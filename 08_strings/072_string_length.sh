#!/usr/bin/env bash
# 072: String length
#
# ${#var} is the number of characters in a variable. You do not need wc or
# any other program to find it. In a UTF-8 locale it counts characters, not
# bytes.
#
# Run: ./run 72

word="shell"
echo "${#word}"           # 5

sentence="two words"
echo "${#sentence}"       # 9: the space counts too

empty=""
echo "${#empty}"          # 0

# A typical use: checking a minimum length.
password="abc"
if ((${#password} < 8)); then
    echo "too short: ${#password} characters"
fi

# echo $#word   # PITFALL: prints 0word: $# is the number of arguments followed by the text "word"

# TRY IT: set word="café" and see whether you get 4 or 5. Then run the lesson
# with LC_ALL=C ./run 72 to count bytes instead.
