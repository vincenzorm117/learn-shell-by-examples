#!/usr/bin/env bash
# 038: if, elif and else
#
# `elif` tries another command when the first one failed, and `else` runs when
# none succeeded. The whole thing ends with `fi`. The `;` before `then` ends
# the command; you can put `then` on the next line instead.
#
# Run: ./run 38

n=7

if ((n < 5)); then        # (( )) succeeds when the comparison is true
    echo "$n is small"
elif ((n < 10)); then
    echo "$n is medium"
else
    echo "$n is large"
fi

# The same shape on one line, handy at the prompt.
if ((n % 2 == 0)); then echo even; else echo odd; fi

# then on its own line, without the ;
if ((n > 0))
then
    echo positive
fi

# if ((n > 0)) then echo yes; fi   # PITFALL: syntax error near `then': it needs a ; or a newline first

# TRY IT: set n=12, then n=3, and guess each output before you run it.
