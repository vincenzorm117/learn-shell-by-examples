#!/usr/bin/env bash
# 078: Upper and lower case
#
# ${var^^} is var in upper case, ${var,,} in lower case. With a single ^ or ,
# only the first character changes. These need bash 4 or newer: the old bash
# 3.2 in macOS's /bin/bash says "bad substitution".
#
# Run: ./run 78

name="ada lovelace"
echo "${name^^}"      # ADA LOVELACE
echo "${name^}"       # Ada lovelace

shout="STOP NOW"
echo "${shout,,}"     # stop now
echo "${shout,}"      # sTOP NOW

# A pattern after the operator limits which characters change.
echo "${name^^[aeiou]}"   # AdA lOvElAcE

# The everyday use: comparing without caring about case.
answer="Yes"
if [[ ${answer,,} == yes ]]; then
    echo "confirmed"
fi

# TRY IT: declare -u big; big="quiet"; echo "$big" - a variable that turns
# everything assigned to it into upper case.
