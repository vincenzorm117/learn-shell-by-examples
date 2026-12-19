#!/usr/bin/env bash
# 140: getopts: option values and errors
#
# A colon after a letter means the option takes a value: with "o:", getopts
# reads -o out.txt (or -oout.txt) and puts the value in $OPTARG. A colon at
# the START of the letters turns off getopts' own messages, so you can write
# your own: an unknown option gives "?" and a missing value gives ":", with
# the option letter in $OPTARG.
#
# Run: ./run 140 -o out.txt -n 3 input.txt
# verify: args -o out.txt -n 3 input.txt

usage() {
    echo "usage: ${0##*/} [-o FILE] [-n COUNT] [-h] INPUT..." >&2
    exit 2
}

output=-                     # - means stdout here
count=1
while getopts ":o:n:h" opt; do
    case $opt in
        o) output=$OPTARG ;;
        n) count=$OPTARG ;;
        h) usage ;;            # lesson 142: help should go to stdout, with status 0
        :) echo "error: -$OPTARG needs a value" >&2; usage ;;
        \?) echo "error: unknown option -$OPTARG" >&2; usage ;;
    esac
done
shift $((OPTIND - 1))

# getopts does not check values: do that yourself.
[[ $count =~ ^[0-9]+$ ]] || { echo "error: -n wants a number, not '$count'" >&2; usage; }
(($# > 0)) || { echo "error: no input files" >&2; usage; }

echo "output: $output"
echo "count: $count"
echo "inputs: $*"

# while getopts "o:n:" opt   # PITFALL: no leading colon: getopts prints its own message too, and $OPTARG is unset on errors

# TRY IT: run `./run 140 -o`, `./run 140 -z x` and `./run 140 -n many x`,
# and check each status with echo $?.
