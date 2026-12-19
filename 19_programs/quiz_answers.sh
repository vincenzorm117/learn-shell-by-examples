# Worked answers for quiz 19: Programs
#
# There is often more than one good answer. If the checks pass, yours is fine.
#
# These challenges are bigger: each is a small program in one function, and
# each is checked with several inputs. Use local for your variables. Do not
# call exit: return a status instead, or the test stops with it.

# 1. Split the CSV line $1 into fields and print each one in brackets, one per
# line. Fields are separated by commas. A field may be wrapped in double
# quotes; then it can contain commas, and two double quotes ("") inside it
# stand for one. For: a,"b, c","say ""hi""",
# print: [a], [b, c], [say "hi"], [] (four lines). (Lesson 186)
parse_csv_line() {
    local line=$1 field="" char quoted=false i
    local -a fields=()
    for ((i = 0; i < ${#line}; i++)); do
        char=${line:i:1}
        if $quoted; then
            if [[ $char != '"' ]]; then
                field+=$char
            elif [[ ${line:i+1:1} == '"' ]]; then
                field+='"'          # "" is one quote: skip the second
                ((i += 1))
            else
                quoted=false        # the closing quote
            fi
        else
            case $char in
                '"') quoted=true ;;
                ,) fields+=("$field"); field="" ;;
                *) field+=$char ;;
            esac
        fi
    done
    fields+=("$field")
    printf '[%s]\n' "${fields[@]}"
}

# 2. A small command with getopts: greet_cli [-u] [-n COUNT] [-g GREETING] NAME
# prints "GREETING, NAME!" COUNT times (default: Hello, once). -u prints it
# in upper case. On a mistake, print nothing on stdout and return 2: for an
# unknown option, a missing NAME or more than one NAME, print on stderr:
#   usage: greet_cli [-u] [-n count] [-g greeting] name
# and when COUNT is not a whole number of 1 or more, print on stderr:
#   greet_cli: -n needs a number
# Hint: start with `local OPTIND`, so it works when called again. (Lesson 185)
greet_cli() {
    local OPTIND option count=1 greeting=Hello upper=false line i
    local usage="usage: greet_cli [-u] [-n count] [-g greeting] name"
    while getopts ':un:g:' option; do
        case $option in
            u) upper=true ;;
            n) count=$OPTARG ;;
            g) greeting=$OPTARG ;;
            *) echo "$usage" >&2; return 2 ;;
        esac
    done
    shift $((OPTIND - 1))
    if (($# != 1)); then
        echo "$usage" >&2
        return 2
    fi
    if [[ ! $count =~ ^[1-9][0-9]*$ ]]; then
        echo "greet_cli: -n needs a number" >&2
        return 2
    fi
    line="$greeting, $1!"
    if $upper; then
        line=${line^^}
    fi
    for ((i = 0; i < count; i++)); do
        echo "$line"
    done
}

# 3. Read text on stdin and print the $1 most common words (3 if $1 is not
# given), one per line as "COUNT WORD", most common first; words with the same
# count in alphabetical order. A word is a run of the letters a-z, compared in
# lower case: "It's" is the two words "it" and "s". Print nothing for empty
# input. (Lesson 185)
top_words() {
    local n=${1:-3}
    tr '[:upper:]' '[:lower:]' |
        tr -cs 'a-z' '\n' |
        grep -v '^$' |
        sort | uniq -c |
        sort -k1,1nr -k2,2 |
        awk -v n="$n" 'NR <= n { print $1, $2 }'
}

# 4. Rotate the copies of the file $1 in the current folder, keeping $2 of
# them: delete $1.$2 if it exists, rename $1.N to $1.N+1 for N from $2-1 down
# to 1 (where they exist), then copy $1 to $1.1. The file $1 itself stays.
# If $1 does not exist, print on stderr "rotate_backups: no such file: $1"
# and return 1, changing nothing. (Lesson 188)
rotate_backups() {
    local file=$1 keep=$2 n
    if [[ ! -f $file ]]; then
        echo "rotate_backups: no such file: $file" >&2
        return 1
    fi
    rm -f "$file.$keep"
    for ((n = keep - 1; n >= 1; n--)); do
        if [[ -e $file.$n ]]; then
            mv "$file.$n" "$file.$((n + 1))"
        fi
    done
    cp "$file" "$file.1"
}

# 5. Read the setting named $2 from the config file $1, and print its value.
# Lines look like "key = value". Spaces around the key and the value do not
# count, and a value may contain = signs. Blank lines and lines starting with
# # (perhaps after spaces) are ignored. If a key is set twice, the last one
# wins. If the key is not there, print nothing and return 1. If the file
# cannot be read, return 2. (Lesson 187)
read_config() {
    local file=$1 wanted=$2 line key value found=false result=""
    [[ -r $file ]] || return 2
    while IFS= read -r line || [[ -n $line ]]; do
        [[ $line =~ ^[[:space:]]*(#|$) ]] && continue
        [[ $line == *=* ]] || continue
        key=${line%%=*}
        value=${line#*=}
        # Trim spaces on both sides: remove the longest run of spaces.
        key=${key#"${key%%[![:space:]]*}"}
        key=${key%"${key##*[![:space:]]}"}
        value=${value#"${value%%[![:space:]]*}"}
        value=${value%"${value##*[![:space:]]}"}
        if [[ $key == "$wanted" ]]; then
            result=$value
            found=true
        fi
    done <"$file"
    $found || return 1
    echo "$result"
}

# 6. retry N COMMAND [ARGS...]: run the command up to N times, until it
# succeeds. After each failed attempt, print "attempt K failed" on stderr
# (K counts from 1). Return 0 as soon as it succeeds, or, if all N attempts
# fail, the status of the last one. (Lesson 190)
retry() {
    local tries=$1 attempt status=0
    shift
    for ((attempt = 1; attempt <= tries; attempt++)); do
        "$@" && return 0
        status=$?
        echo "attempt $attempt failed" >&2
    done
    return "$status"
}

# 7. Tidy the current folder: move each file (not folders, not hidden files)
# into a folder named after its extension in lower case, or "other" if its
# name has no dot. Create the folders as needed. Print "NAME -> FOLDER/" for
# each file moved, in the order the shell's * lists them. If the target
# already exists, leave the file where it is and print "skip: NAME" on stderr.
# (Lesson 189)
organize_here() {
    local path folder
    for path in *; do
        [[ -f $path ]] || continue
        if [[ $path == *.* ]]; then
            folder=${path##*.}
            folder=${folder,,}
        else
            folder=other
        fi
        if [[ -e $folder/$path ]]; then
            echo "skip: $path" >&2
            continue
        fi
        mkdir -p "$folder"
        mv "$path" "$folder/"
        echo "$path -> $folder/"
    done
}
