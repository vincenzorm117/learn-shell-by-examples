#!/usr/bin/env bash
# 154: Moving files without losing any
#
# mv replaces whatever is at the target, silently. `mv -n` never overwrites
# and `mv -i` asks first. To write a file that others may be reading, write a
# temporary file in the same folder and mv it into place: a rename is atomic,
# so a reader sees the old file or the new one, never half of one.
#
# Run: ./run 154

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1
echo "the real report" >report.txt
echo "a draft" >draft.txt

mv -n draft.txt report.txt   # report.txt exists, so nothing is moved (newer
                             # GNU mv also prints a note and exits 1)
cat report.txt               # the real report
ls                           # draft.txt report.txt

# Checking first gives you a message, and a choice of what to do instead.
move_safely() {
    if [[ -e $2 ]]; then
        echo "not moving $1: $2 already exists" >&2
        return 1
    fi
    mv -- "$1" "$2"
}
move_safely draft.txt report.txt   # not moving draft.txt: report.txt already exists
move_safely draft.txt "draft 1.txt" && ls   # draft 1.txt report.txt

# An atomic write. mktemp makes a new empty file from the template, with the
# Xs replaced by random characters.
tmp=$(mktemp settings.txt.XXXXXX)
printf 'size=10\ncolor=blue\n' >"$tmp"
mv -- "$tmp" settings.txt
cat settings.txt   # size=10 and color=blue, on two lines

# mv draft.txt report.txt     # PITFALL: the real report is gone, no warning
# tmp=$(mktemp) ... mv "$tmp" settings.txt   # PITFALL: mktemp alone uses /tmp,
#     # which may be another disk; then mv copies instead of renaming and the
#     # write is no longer atomic
# Note: mktemp makes files only you can read (lesson 155). chmod the temp
# file before the mv if others need to read the result.

# TRY IT: add `mv -i draft.txt report.txt` and answer the question it asks.
