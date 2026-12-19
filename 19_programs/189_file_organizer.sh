#!/usr/bin/env bash
# 189: Program: file organizer
#
# Tidies a folder by moving each file into a subfolder named after its
# extension: photo.JPG goes to jpg/, notes.txt to txt/, and files with no
# extension to other/. It never overwrites a file, skips hidden files, and has
# a --dry-run mode that only prints what it would do, which is a good habit
# for any script that moves or deletes things.
#
# Try: ./run 189 --dry-run ~/Downloads    (dry run: nothing is moved)
#      ./run 189 --demo
#
# Run: ./run 189
# verify: args --demo

set -euo pipefail

program=organize
dry_run=false
quiet=false
demo_dir=""

usage() {
    cat <<EOF
usage: $program [-n] [-q] FOLDER

Moves each file in FOLDER into a subfolder named after its extension, in
lower case (other/ for files without one). Subfolders and hidden files are
left alone, and existing files are never overwritten.

  -n, --dry-run   only show what would be moved
  -q, --quiet     print only the summary
      --demo      try it on a temporary folder
  -h, --help      show this help
EOF
}

die() {
    printf '%s: %s\n' "$program" "$1" >&2
    exit 2
}

cleanup() {
    if [[ -n $demo_dir ]]; then rm -rf "$demo_dir"; fi
}
trap cleanup EXIT

# folder_for <file name>: prints the folder a file belongs in.
folder_for() {
    local name=$1 extension
    if [[ $name == *.* && $name != *. ]]; then
        extension=${name##*.}
        echo "${extension,,}"          # ,, makes it lower case
    else
        echo other
    fi
}

# organize <folder>
organize() {
    local dir=${1%/} path name folder target
    local -A counts=()                 # folder -> how many files went there
    local skipped=0
    [[ -d $dir ]] || die "'$dir' is not a folder"

    for path in "$dir"/*; do
        name=$(basename "$path")
        [[ -f $path ]] || continue     # not a file (or no match at all)
        folder=$(folder_for "$name")
        target=$dir/$folder/$name

        if [[ -e $target ]]; then
            echo "skip: $folder/$name already exists" >&2
            ((skipped += 1))
            continue
        fi
        $quiet || echo "$name -> $folder/"
        if ! $dry_run; then
            mkdir -p "$dir/$folder"
            mv "$path" "$target"
        fi
        counts[$folder]=$((${counts[$folder]:-0} + 1))
    done

    local moved=0
    for folder in "${!counts[@]}"; do
        ((moved += counts[$folder]))
    done
    if $dry_run; then
        printf 'would move %d file(s) into %d folder(s)' "$moved" "${#counts[@]}"
    else
        printf 'moved %d file(s) into %d folder(s)' "$moved" "${#counts[@]}"
    fi
    printf ', skipped %d\n' "$skipped"
}

# demo: a messy folder, a dry run, then the real thing.
demo() {
    demo_dir=$(mktemp -d)
    cd "$demo_dir"
    mkdir mess mess/txt
    touch mess/photo.JPG mess/notes.txt mess/todo.TXT mess/Makefile \
        "mess/my song.mp3" mess/report.pdf mess/.hidden mess/txt/notes.txt

    echo "== dry run"
    organize mess 2>&1
    echo
    echo "== for real"
    dry_run=false
    organize mess 2>&1
    echo
    echo "== the folder now"
    find mess -type f | sort
}

main() {
    while (($# > 0)); do
        case $1 in
            -n | --dry-run) dry_run=true; shift ;;
            -q | --quiet) quiet=true; shift ;;
            --demo) dry_run=true; demo; exit 0 ;;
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
    organize "$1"
}

main "$@"

# TRY IT: add an --into-dates option that sorts files into folders by the
# year they were last changed instead (ls -l, or date -r FILE +%Y on both
# macOS and Linux).
