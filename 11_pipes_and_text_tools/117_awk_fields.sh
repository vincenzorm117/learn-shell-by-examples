#!/usr/bin/env bash
# 117: awk: fields
#
# awk is a small language for text in columns. It splits each line into
# fields: $1 is the first, $NF the last, NF is how many there are and $0 is
# the whole line. By default, fields are separated by any run of spaces or
# tabs; -F sets another separator. Put the awk program in single quotes, so
# the shell leaves its $1 alone.
#
# Run: ./run 117

table='ada    36  london
grace  45  new york
linus  28  helsinki'

awk '{ print $1 }' <<<"$table"            # the names
awk '{ print $2, $1 }' <<<"$table"        # a comma puts a space between
awk '{ print $1 "-" $2 }' <<<"$table"     # side by side, they are joined: ada-36
awk '{ print NF, $NF }' <<<"$table"       # "new york" is two fields: 4 york

# -F sets the field separator, here a comma.
csv='name,age,city
ada,36,london
grace,45,new york'
awk -F, '{ print $3 }' <<<"$csv"          # city, london, new york

# printf works as in the shell, for columns that line up.
awk -F, '{ printf "%-6s|%4s\n", $1, $2 }' <<<"$csv"

# OFS is the separator between printed fields. -v sets an awk variable.
awk -F, -v OFS=';' '{ print $1, $2 }' <<<"$csv"   # name;age ...

# A shell value goes in with -v, not by pasting it into the program.
min_age=40
awk -v min="$min_age" '$2 > min { print $1 }' <<<"$table"   # grace (lesson 118 explains this)

# awk "{ print $1 }"   # PITFALL: in double quotes the shell replaces $1 first (with nothing), so awk prints whole lines

# TRY IT: print each line's fields in reverse order with a loop:
# awk '{ for (i = NF; i > 0; i--) printf "%s ", $i; print "" }'
