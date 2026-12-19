#!/usr/bin/env bash
# 163: Running jobs in parallel with xargs -P
#
# `xargs -P N` runs up to N commands at once, feeding each its share of the
# input. With -n 1 every command gets one item. That is the shortest way to
# use all your CPU cores on a list of files. Outputs arrive in finishing
# order, so sort them when the order matters.
#
# Run: ./run 163

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1
seq 1 3 >a.txt   # 3 lines
seq 1 5 >b.txt   # 5 lines
seq 1 1 >c.txt   # 1 line
seq 1 4 >d.txt   # 4 lines

# Count the lines of each file, 3 files at a time. xargs adds the file name
# after `bash -c 'script' _`, so the script sees it as $1 (the _ fills $0).
printf '%s\n' *.txt |
    xargs -P 3 -n 1 bash -c 'sleep 0.2; echo "$1 $(($(wc -l <"$1")))"' _ |
    sort
# a.txt 3
# b.txt 5
# c.txt 1
# d.txt 4

# File names with spaces: give xargs NUL-separated names (lesson 151).
touch "with space.txt"
printf '%s\0' *.txt | xargs -0 -P 4 -n 1 bash -c 'echo "got [$1]"' _ | sort | tail -n 1
# got [with space.txt]

# Timing: six sleeps of 0.3s, three at a time, take about 0.6s, not 1.8s.
# Each input line becomes the argument of one sleep.
start=$EPOCHREALTIME
printf '%s\n' 0.3 0.3 0.3 0.3 0.3 0.3 | xargs -P 3 -n 1 sleep
end=$EPOCHREALTIME
echo "took about $(( (10#${end//[!0-9]/} - 10#${start//[!0-9]/}) / 1000 )) ms"   # a bit over 600

# xargs -P 3 -n 1 echo <<<"a b"   # Note: plain xargs splits on spaces and
#                                 # newlines, and handles quotes; use -0
# ls | xargs -P 4 gzip            # PITFALL: without -n, xargs may pass all
#                                 # names to one command, so nothing runs in parallel

# TRY IT: change -P 3 to -P 1 and time the run with `time ./run 163`.
