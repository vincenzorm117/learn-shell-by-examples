#!/usr/bin/env bash
# 141: Long options by hand
#
# getopts only knows short options. For --name style options, loop with
# `case` and `shift` (lesson 138). Accept both --name=value and --name value,
# treat -- as "the options end here", and keep everything else as plain
# arguments. A value can start with -, so don't reject one that does; just
# check that there is one.
#
# Run: ./run 141 --verbose --name=Ada --count 3 -- --not-an-option file
# verify: args --verbose --name=Ada --count 3 -- --not-an-option file

die() { echo "error: $*" >&2; exit 2; }

verbose=no
name=world
count=1
args=()
while (($# > 0)); do
    case $1 in
        -v | --verbose) verbose=yes ;;
        --name=*) name=${1#*=} ;;          # everything after the first =
        --name)
            (($# >= 2)) || die "--name needs a value"
            name=$2
            shift
            ;;
        --count=*) count=${1#*=} ;;
        --count)
            (($# >= 2)) || die "--count needs a value"
            count=$2
            shift
            ;;
        --)
            shift
            args+=("$@")                   # the rest, as is
            break
            ;;
        -*) die "unknown option: $1" ;;
        *) args+=("$1") ;;
    esac
    shift
done

echo "verbose=$verbose name=$name count=$count"
echo "arguments (${#args[@]}):"
for arg in "${args[@]}"; do
    echo "  [$arg]"
done

# --name=*) name=${1#--name} ;;   # PITFALL: keeps the =, so name is "=Ada"

# TRY IT: run `./run 141 --name` and `./run 141 --nmae=x`. Then make -n a
# short form of --name.
