#!/usr/bin/env bash
# 142: Usage and help messages
#
# A script should explain itself. With -h or --help, print the help to
# stdout and exit 0: the user asked for it, and may want to page or grep it.
# When the arguments are wrong, print a short usage line to stderr and exit
# 2, the usual code for "called wrongly". A heredoc keeps longer help
# readable in the source.
#
# This lesson is run with no arguments, so it shows the error case and
# exits with status 2 on purpose.
#
# Run: ./run 142 --help
# verify: fails

prog=${0##*/}

usage() {
    cat <<EOT
Usage: $prog [-q] NAME...

Greet each NAME.

Options:
  -q, --quiet   print only the names
  -h, --help    show this help and exit

Exit status: 0 on success, 2 if called wrongly.
EOT
}

# For mistakes: the first line of the usage, a hint, and status 2.
usage_error() {
    echo "$prog: $*" >&2
    echo "Usage: $prog [-q] NAME...   (try --help)" >&2
    exit 2
}

quiet=no
names=()
for arg in "$@"; do
    case $arg in
        -h | --help) usage; exit 0 ;;
        -q | --quiet) quiet=yes ;;
        -*) usage_error "unknown option: $arg" ;;
        *) names+=("$arg") ;;
    esac
done
((${#names[@]} > 0)) || usage_error "no NAME given"

for name in "${names[@]}"; do
    if [[ $quiet == yes ]]; then echo "$name"; else echo "Hello, $name!"; fi
done

# -h) usage >&2; exit 1 ;;   # PITFALL: help on stderr with a failure status: `./run 142 -h | less` shows nothing

# TRY IT: run `./run 142 --help`, `./run 142 Ada Grace`, `./run 142 -x`
# and `./run 142`, each followed by `; echo "status $?"`.
