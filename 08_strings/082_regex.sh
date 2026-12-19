#!/usr/bin/env bash
# 082: Regular expressions with =~
#
# [[ string =~ regex ]] succeeds when the extended regular expression matches.
# The whole match lands in BASH_REMATCH[0], and each ( ) group in
# BASH_REMATCH[1], [2] and so on. Keep the regex in a variable and leave that
# variable unquoted: it avoids all quoting trouble.
#
# Run: ./run 82

re='^([a-z]+)-([0-9]+)$'
tag="build-42"
if [[ $tag =~ $re ]]; then
    echo "matched: ${BASH_REMATCH[0]}"   # build-42
    echo "name:    ${BASH_REMATCH[1]}"   # build
    echo "number:  ${BASH_REMATCH[2]}"   # 42
fi

[[ "release" =~ $re ]] || echo "release does not match"

# Without ^ and $ the regex may match anywhere in the string.
[[ "version 10.2 is out" =~ [0-9]+\.[0-9]+ ]] && echo "found ${BASH_REMATCH[0]}"

date_re='^([0-9]{4})-([0-9]{2})-([0-9]{2})$'
if [[ 2024-03-15 =~ $date_re ]]; then
    echo "day ${BASH_REMATCH[3]} of month ${BASH_REMATCH[2]}"
fi

# [[ $tag =~ "^[a-z]+" ]]   # PITFALL: no match: quoted text is matched literally, ^ included
# [[ 42 =~ ^\d+$ ]]        # PITFALL: no match: \d is not part of extended regexes; write [0-9]

# TRY IT: write a regex that matches an e-mail address and captures the part
# after the @.
