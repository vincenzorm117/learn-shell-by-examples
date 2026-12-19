#!/usr/bin/env bash
# 059: Menus with select
#
# `select` prints a numbered menu on stderr, reads a number, and sets the
# variable to the chosen item (empty if the number is not on the menu). It
# loops until break, or until input ends. $REPLY holds what was typed.
#
# Run: ./run 59
# verify: stdin 2\n9\n3\n

PS3="Pick a fruit: "      # the prompt select shows

select fruit in apple pear "quit"; do
    if [[ $fruit == quit ]]; then
        echo "bye"
        break
    elif [[ -n $fruit ]]; then
        echo "you picked $fruit"
    else
        echo "$REPLY is not on the menu"
    fi
done

# TRY IT: run it, and press Ctrl-D at the prompt instead of a number.
