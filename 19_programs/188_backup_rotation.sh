#!/usr/bin/env bash
# 188: Program: backups with rotation
#
# Packs a folder into a .tar.gz and keeps only the newest few copies, the way
# log files are rotated: the newest is always NAME.1.tar.gz, the one before it
# NAME.2.tar.gz, and so on, and the oldest falls off the end. This program
# reads its options with a while/case loop instead of getopts, because it
# takes long options such as --keep 3 (section 13 shows both ways).
#
# Try: ./run 188 --dry-run --dest /tmp/backups 01_getting_started
#      ./run 188 --demo     (four backups of a scratch folder, keeping three)
#
# Run: ./run 188
# verify: args --demo

set -euo pipefail

program=backup
dry_run=false
demo_dir=""
partial=""    # an archive that is still being written

usage() {
    cat <<EOF
usage: $program [options] FOLDER

Saves FOLDER as DEST/NAME.1.tar.gz, after renaming the older copies to
NAME.2.tar.gz, NAME.3.tar.gz and so on, and deleting those past --keep.

  -k, --keep N     how many copies to keep (default 5)
  -d, --dest DIR   where to put them (default \$BACKUP_DIR, else ~/backups)
  -n, --dry-run    only show what would be done
      --demo       try it out in a temporary folder
  -h, --help       show this help
EOF
}

die() {
    printf '%s: %s\n' "$program" "$1" >&2
    exit 2
}

cleanup() {
    if [[ -n $partial ]]; then rm -f "$partial"; fi
    if [[ -n $demo_dir ]]; then rm -rf "$demo_dir"; fi
}
trap cleanup EXIT

# act <command...>: shows a command, and runs it unless this is a dry run.
act() {
    echo "  $*"
    if ! $dry_run; then
        "$@"
    fi
}

# backup <folder> <dest> <keep>
backup() {
    local source=${1%/} dest=$2 keep=$3
    local name number file
    name=$(basename "$source")
    [[ -d $source ]] || die "'$source' is not a folder"

    echo "backing up $source to $dest (keeping $keep)"
    act mkdir -p "$dest"

    # 1. Write the new archive under a temporary name. If tar fails, set -e
    #    stops the script, cleanup deletes the partial file, and the old
    #    backups are untouched.
    if $dry_run; then
        partial=$dest/.$name.partial
    else
        partial=$(mktemp "$dest/.$name.XXXXXX")
    fi
    act tar -czf "$partial" -C "$(dirname "$source")" "$name"

    # 2. Delete the copies that would be pushed past the limit. Their numbers
    #    can be anything, so look at every one.
    for file in "$dest/$name".*.tar.gz; do
        [[ -e $file ]] || continue          # the glob matched nothing
        number=${file#"$dest/$name".}       # "3.tar.gz"
        number=${number%.tar.gz}            # "3"
        [[ $number =~ ^[0-9]+$ ]] || continue
        if ((number >= keep)); then
            act rm "$file"
        fi
    done

    # 3. Shift the others up by one, oldest first so none is overwritten.
    for ((number = keep - 1; number >= 1; number--)); do
        file=$dest/$name.$number.tar.gz
        if [[ -e $file ]]; then
            act mv "$file" "$dest/$name.$((number + 1)).tar.gz"
        fi
    done

    # 4. The new archive becomes number 1.
    act mv "$partial" "$dest/$name.1.tar.gz"
    partial=""
}

# demo: four backups of a folder that changes, keeping three.
demo() {
    demo_dir=$(mktemp -d)
    cd "$demo_dir"                  # short, relative paths from here on
    mkdir project
    echo "hello" >project/readme.txt

    local round
    for round in 1 2 3 4; do
        echo "version $round" >project/notes.txt
        backup project backups 3
        echo
    done

    echo "the backups now:"
    ls backups
    echo "notes.txt in each one:"
    for round in 1 2 3; do
        printf '  project.%s.tar.gz: ' "$round"
        tar -xzOf "backups/project.$round.tar.gz" project/notes.txt   # -O: to stdout
    done
}

main() {
    local keep=5 dest=${BACKUP_DIR:-$HOME/backups}

    while (($# > 0)); do
        case $1 in
            -k | --keep)
                (($# >= 2)) || die "$1 needs a number"
                [[ $2 =~ ^[1-9][0-9]*$ ]] || die "$1 needs a number of 1 or more"
                keep=$2
                shift 2 ;;
            -d | --dest)
                (($# >= 2)) || die "$1 needs a folder"
                dest=$2
                shift 2 ;;
            -n | --dry-run) dry_run=true; shift ;;
            --demo) demo; exit 0 ;;
            -h | --help) usage; exit 0 ;;
            --) shift; break ;;
            -*) die "unknown option $1" ;;
            *) break ;;
        esac
    done

    if (($# == 0)); then
        usage
        exit 0
    fi
    (($# == 1)) || die "give one folder"
    backup "$1" "$dest" "$keep"
}

main "$@"

# TRY IT: make the archive name include the date instead, with
# $(date +%Y-%m-%d), and keep the newest N by sorting the names.
