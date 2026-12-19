# Worked answers for quiz 13: Scripts and arguments
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# Each challenge is a function that handles its "$@" the way a script would.
# Use return, not exit, for the status. Inside a function that uses getopts,
# write `local OPTIND`, or a second call starts where the first one stopped.

# 1. Print how many arguments there are. (Lesson 137)
count_args() {
    echo "$#"
}

# 2. Print the last argument. With no arguments, print nothing.
# (Lesson 137)
last_arg() {
    if (($# > 0)); then
        printf '%s\n' "${!#}"
    fi
}

# 3. Print every argument in square brackets, all on one line, separated by
# spaces: for a "b c" print: [a] [b c]  With no arguments, print an empty
# line. (Lesson 137)
bracketed() {
    local out=() arg
    for arg in "$@"; do
        out+=("[$arg]")
    done
    echo "${out[*]}"
}

# 4. Print the 1st, 3rd, 5th... arguments, one per line. (Lesson 138)
every_other() {
    while (($# > 0)); do
        printf '%s\n' "$1"
        shift 2 || break
    done
}

# 5. The arguments come in pairs: a key, then its value. Print "key=value"
# for each pair, one per line. If the number of arguments is odd, print
# only "error: odd number of arguments" to stderr and return 2.
# (Lesson 138)
pairs() {
    if (($# % 2 != 0)); then
        echo "error: odd number of arguments" >&2
        return 2
    fi
    while (($# > 0)); do
        printf '%s=%s\n' "$1" "$2"
        shift 2
    done
}

# 6. Accept the flags -a, -b and -c, in any order and combination (-ac
# too), followed by other arguments. Print which flags were given, then the
# other arguments, one per line:
#   flags -c -a x y   prints   a=yes b=no c=yes, then x, then y
# An unknown flag: return 2 (any message is fine). (Lesson 139)
flags() {
    local OPTIND opt a=no b=no c=no
    while getopts "abc" opt; do
        case $opt in
            a) a=yes ;;
            b) b=yes ;;
            c) c=yes ;;
            *) return 2 ;;
        esac
    done
    shift $((OPTIND - 1))
    echo "a=$a b=$b c=$c"
    (($# == 0)) || printf '%s\n' "$@"
}

# 7. Accept -n COUNT (default 10), then file names. Print the count, then
# each file name on its own line. Errors, printed to stderr, with status 2:
#   -n with a value that is not a whole number, or with no value at all:
#     error: -n needs a number
#   any other option, such as -q:   error: unknown option -q
# (Lesson 140)
head_args() {
    local OPTIND opt count=10
    while getopts ":n:" opt; do
        case $opt in
            n) count=$OPTARG ;;
            :) echo "error: -n needs a number" >&2; return 2 ;;
            *) echo "error: unknown option -$OPTARG" >&2; return 2 ;;
        esac
    done
    shift $((OPTIND - 1))
    if [[ ! $count =~ ^[0-9]+$ ]]; then
        echo "error: -n needs a number" >&2
        return 2
    fi
    echo "$count"
    (($# == 0)) || printf '%s\n' "$@"
}

# 8. Accept --verbose, and --name VALUE or --name=VALUE, anywhere, and --
# to end the options. Print "name=NAME verbose=yes" (or no; the name is
# "none" if not given), then the other arguments, one per line. Errors, to
# stderr, with status 2:
#   --name at the end, with no value:   error: --name needs a value
#   any other word starting with -:     error: unknown option: --colour
# (Lesson 141)
long_opts() {
    local name=none verbose=no args=()
    while (($# > 0)); do
        case $1 in
            --verbose) verbose=yes ;;
            --name=*) name=${1#*=} ;;
            --name)
                if (($# < 2)); then
                    echo "error: --name needs a value" >&2
                    return 2
                fi
                name=$2
                shift
                ;;
            --)
                shift
                args+=("$@")
                break
                ;;
            -*)
                echo "error: unknown option: $1" >&2
                return 2
                ;;
            *) args+=("$1") ;;
        esac
        shift
    done
    echo "name=$name verbose=$verbose"
    ((${#args[@]} == 0)) || printf '%s\n' "${args[@]}"
}

# 9. Print the arguments before the first -- and those after it, as two
# lines: "before: a b" and "after: c -d". Without a --, everything is
# "before" and the after line is "after: " (with nothing after the space).
# (Lesson 141)
split_dashes() {
    local before=()
    while (($# > 0)) && [[ $1 != -- ]]; do
        before+=("$1")
        shift
    done
    (($# > 0)) && shift
    echo "before: ${before[*]}"
    echo "after: $*"
}

# 10. A command that is used as: copy SRC DEST. With -h or --help as the
# first argument, print "usage: copy SRC DEST" to stdout and return 0.
# Unless there are exactly two arguments, print the same line to stderr and
# return 2. Otherwise print "copying SRC to DEST". (Lesson 142)
copy() {
    case ${1:-} in
        -h | --help)
            echo "usage: copy SRC DEST"
            return 0
            ;;
    esac
    if (($# != 2)); then
        echo "usage: copy SRC DEST" >&2
        return 2
    fi
    echo "copying $1 to $2"
}

# 11. Print the total number of lines in all the files named as arguments,
# or in stdin if there are none. Print just the number. (Lesson 143)
count_input_lines() {
    cat -- "$@" | wc -l | tr -d ' '
}

# 12. Print the longest line in the files named as arguments, or in stdin if
# there are none. If several are equally long, print the first. (Lesson 143)
longest_line() {
    awk 'length($0) > max { max = length($0); line = $0 } END { print line }' "$@"
}

# 13. $1 is the path of a file, relative or absolute. Print the full path of
# the folder it is in, starting with /. Do not change the current folder.
# (Lesson 144)
folder_of() {
    (cd -- "$(dirname -- "$1")" && pwd)
}

# --- given ---
# Used by challenge 14: handles `notes add`. Call it from your notes.
notes_add() {
    if (($# == 0)); then
        echo "error: add needs text" >&2
        return 2
    fi
    echo "added: $*"
}
# --- end given ---

# 14. A small tool with subcommands, written with a main-style dispatch:
#   notes add TEXT...   prints "added: TEXT" (all the words, with spaces)
#   notes help          prints "usage: notes add TEXT... | notes help"
# Errors, to stderr, with status 2: with no command, print the usage line;
# for add with no text, print "error: add needs text"; for an unknown
# command, print "error: unknown command: NAME". (Lesson 145)
notes() {
    local usage="usage: notes add TEXT... | notes help"
    if (($# == 0)); then
        echo "$usage" >&2
        return 2
    fi
    local command=$1
    shift
    case $command in
        add) notes_add "$@" ;;
        help) echo "$usage" ;;
        *)
            echo "error: unknown command: $command" >&2
            return 2
            ;;
    esac
}

# 15. Print the value of a setting. $1 is a config file of key=value lines
# (lines starting with # are comments), $2 is the key and $3 the default.
# Print the value of the environment variable APP_KEY (the key in capitals,
# so APP_COLOR for color) if it is set; else the value in the file; else the
# default. The file may not exist. Do not run the file with source.
# (Lesson 146)
get_setting() {
    local env_name="APP_${2^^}" key value
    if [[ -n ${!env_name:-} ]]; then
        echo "${!env_name}"
        return 0
    fi
    if [[ -r $1 ]]; then
        while IFS='=' read -r key value; do
            [[ $key == \#* ]] && continue
            if [[ $key == "$2" ]]; then
                echo "$value"
                return 0
            fi
        done <"$1"
    fi
    echo "$3"
}
