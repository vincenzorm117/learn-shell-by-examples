#!/usr/bin/env bash
# 058: Looping over command output
#
# To loop over the lines a command prints, use while read with
# `< <(command)`. That runs the command and feeds its output to the loop.
# Piping into the loop (`command | while read`) also reads the lines, but the
# loop then runs in a separate copy of the shell, so variables set inside are
# lost when it ends.
#
# Run: ./run 58

count=0
while IFS= read -r line; do
    ((count++))
    echo "got: $line"
done < <(printf '%s\n' "first line" "second line")
echo "count is $count"

# The same with a pipe: the loop works, but count is changed in a copy.
count=0
printf '%s\n' "first line" "second line" | while IFS= read -r line; do
    ((count++))
done
echo "after the pipe, count is still $count"

# for over $( ) splits on spaces, not lines.
for word in $(printf '%s\n' "first line" "second line"); do
    echo "word: $word"
done

# TRY IT: replace the printf with `ls /` in the first loop.
