#!/usr/bin/env bash
# 012: Read-only variables
#
# `readonly` makes a variable a constant: any later assignment, or `unset`, is
# an error. Use it for settings that must not change once the script starts.
# The convention is an UPPERCASE name for such constants.
#
# Run: ./run 12

readonly MAX_RETRIES=3
readonly APP_NAME="backup tool"
echo "$APP_NAME tries $MAX_RETRIES times"

# You can also mark an existing variable read-only.
greeting="hi"
readonly greeting
echo "$greeting"

# MAX_RETRIES=5     # PITFALL: "MAX_RETRIES: readonly variable"; the value stays 3
# unset APP_NAME    # PITFALL: "unset: APP_NAME: cannot unset: readonly variable"

# TRY IT: run `readonly -p` at the end to list every read-only variable,
# including several that bash itself makes read-only.
