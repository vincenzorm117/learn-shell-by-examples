#!/usr/bin/env bash
# 185: Program: word frequency counter
#
# The first of six complete programs that put the course together. This one
# counts the words in files, or on stdin, and prints the most common ones. It
# shows the usual layout of a script: strict mode, a usage message, getopts,
# small functions, and a pipeline of text tools doing the real work.
#
# Try: ./run 185 -n 3 01_getting_started/*.sh
#      printf 'a b a\n' | ./run 185
#
# Run: ./run 185
# verify: stdin the cat sat on the mat\nthe dog sat on the log\nThe end

set -euo pipefail   # strict mode (section 12)
export LC_ALL=C     # plain bytes: sort and tr act the same on every system

program=wordfreq    # the name used in messages

usage() {
    cat <<EOF
usage: $program [-n N] [-m LENGTH] [file...]

Prints the N most common words (default 10) in the files, or in stdin when
no file is given. Words are compared in lower case.

  -n N        show the top N words
  -m LENGTH   ignore words shorter than LENGTH letters (default 1)
  -h          show this help
EOF
}

# die <message>: prints an error and the usage hint, then exits with status 2.
die() {
    printf '%s: %s\n' "$program" "$1" >&2
    printf "Try '%s -h' for help.\n" "$program" >&2
    exit 2
}

# is_number <text>: succeeds if the text is a whole number of 1 or more.
is_number() {
    [[ $1 =~ ^[1-9][0-9]*$ ]]
}

# words: reads text on stdin, prints one lower-case word per line.
words() {
    tr '[:upper:]' '[:lower:]' |   # lower case first
        tr -cs "a-z'" '\n' |       # anything but letters and ' ends a word
        sed "s/^'*//; s/'*\$//" |  # quotes around a word are not part of it
        grep -v '^$' || true       # no words at all is fine, not an error
}

# top <n> <min length>: reads words, prints "count word" for the top n.
top() {
    local n=$1 min=$2
    awk -v min="$min" 'length($0) >= min' |
        sort | uniq -c |
        sort -k1,1nr -k2,2 |       # most common first; ties in a-z order
        awk -v n="$n" 'NR <= n { printf "%5d  %s\n", $1, $2 }'
    # Why not head -n "$n"? head quits early, and on big inputs sort is then
    # killed by SIGPIPE (status 141). With pipefail, set -e would stop the
    # script with that status. awk reads to the end, so nothing is killed.
}

main() {
    local count=10 min_length=1 option

    while getopts ':n:m:h' option; do
        case $option in
            n) is_number "$OPTARG" || die "-n needs a number, not '$OPTARG'"
               count=$OPTARG ;;
            m) is_number "$OPTARG" || die "-m needs a number, not '$OPTARG'"
               min_length=$OPTARG ;;
            h) usage; exit 0 ;;
            :) die "-$OPTARG needs a value" ;;
            *) die "unknown option -$OPTARG" ;;
        esac
    done
    shift $((OPTIND - 1))

    # Reading a terminal would wait for typing; most likely the user forgot
    # to give a file, so show the help instead.
    if (($# == 0)) && [[ -t 0 ]]; then
        usage
        exit 0
    fi

    local file
    for file in "$@"; do
        [[ -r $file ]] || die "cannot read '$file'"
    done

    # cat with no arguments reads stdin, with arguments reads the files.
    cat "$@" | words | top "$count" "$min_length"
}

main "$@"

# With the verify input above, the output is:
#     5  the
#     2  on
#     2  sat
#     1  cat
#     ...

# TRY IT: add a -s option that reads a list of "stop words" (the, a, of...)
# from a file and leaves them out. Hint: grep -vxF -f stopwords.txt
