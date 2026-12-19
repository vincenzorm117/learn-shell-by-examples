#!/usr/bin/env bash
# 053: until
#
# `until` is while turned around: it repeats as long as the command fails,
# and stops at the first success. Use it when "keep going until X" reads more
# naturally, such as waiting for something to appear.
#
# Run: ./run 53

n=1
until ((n > 3)); do
    echo "n is $n"
    ((n++))
done

# Wait for a file. Here a background job makes it after a moment.
dir=$(mktemp -d)
(sleep 1; touch "$dir/ready") &   # & runs it in the background
tries=0
until [[ -e $dir/ready ]]; do
    ((tries++))
    sleep 0.2
done
echo "the file appeared (after some tries)"
rm -rf "$dir"

# TRY IT: print $tries too. Why can the number differ between runs?
