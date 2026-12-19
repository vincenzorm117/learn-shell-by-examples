#!/usr/bin/env bash
# 146: Configuration: environment variables and config files
#
# Settings usually come from three places, each overriding the one before:
# defaults in the script, a config file, and environment variables (for one
# run: `GREETING=Hi ./run 146`). ${VAR:-default} handles the environment. A
# config file of key=value lines is safest read line by line: `source`-ing
# it would run any command written in it.
#
# Run: ./run 146     or:  GREETING=Hey ./run 146

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

# 1. Defaults, overridden by the environment if set there.
greeting=${GREETING:-Hello}
name=${NAME_TO_GREET:-world}
echo "1. $greeting, $name!"

# A VAR=value prefix sets a variable for one command only, in its
# environment (here a child bash, which prints it).
NAME_TO_GREET=Ada bash -c 'echo "   the child sees NAME_TO_GREET=$NAME_TO_GREET"'
echo "   ours is still: ${NAME_TO_GREET:-unset}"

# 2. A config file: comments, blank lines and key = value with spaces.
cat >"$dir/app.conf" <<'CONF'
# settings for the greeter
name = Grace
color=blue

danger=$(echo "this would run if the file were sourced")
CONF

declare -A config=()
while IFS='=' read -r key value; do
    key=${key//[[:space:]]/}                  # remove spaces in the key
    [[ -z $key || $key == \#* ]] && continue  # skip blanks and comments
    value=${value#"${value%%[![:space:]]*}"}  # trim spaces at the start
    config[$key]=$value
done <"$dir/app.conf"

for key in "${!config[@]}"; do
    echo "   config: $key=${config[$key]}"
done | sort

# 3. Combine: the environment wins over the file, the file over the default.
name=${NAME_TO_GREET:-${config[name]:-world}}
color=${COLOR:-${config[color]:-none}}
echo "3. $greeting, $name! (color: $color)"

# source "$dir/app.conf"   # PITFALL: runs every line as shell code, so a config file can run any command

# TRY IT: run `NAME_TO_GREET=Linus COLOR=red ./run 146`.
