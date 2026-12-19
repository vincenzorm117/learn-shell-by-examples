#!/usr/bin/env bash
# 047: case patterns
#
# Each case pattern is a glob, like in [[ == ]]: *, ? and [...] work, and |
# separates alternatives. A branch can end with ;& to fall through into the
# next branch without testing it, or with ;;& to keep testing the patterns
# that follow.
#
# Run: ./run 47

for answer in y YES no maybe; do    # repeat for each word (lesson 049)
    case $answer in
        [yY] | [yY][eE][sS]) echo "$answer: yes" ;;
        [nN]*) echo "$answer: no" ;;
        *) echo "$answer: not sure" ;;
    esac
done

file="photo.JPG"
case $file in
    *.jpg | *.JPG | *.png) echo "$file is an image" ;;
    *) echo "$file is something else" ;;
esac

# ;& falls through: the next branch runs without being tested.
level=2
case $level in
    3) echo "level 3 setup" ;&
    2) echo "level 2 setup" ;&
    1) echo "level 1 setup" ;;
esac

# ;;& goes on testing the patterns below.
word="Ab"
case $word in
    [A-Z]*) echo "$word starts with a capital" ;;&
    *b) echo "$word ends in b" ;;&
    ??) echo "$word has two characters" ;;
esac

# TRY IT: set level=3, then level=1, and run it again.
