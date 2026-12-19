#!/usr/bin/env bash
# 152: File size and modification time
#
# `wc -c < file` gives the size in bytes everywhere. stat gives size and time
# too, but its options differ: GNU stat (Linux) says -c %s, BSD stat (macOS)
# says -f %z. Find out once which one you have and wrap it in a function.
# To compare two times, [[ a -nt b ]] ("newer than") needs no stat at all.
#
# Run: ./run 152

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1

printf 'hello\n' >small.txt
size=$(wc -c <small.txt)   # macOS pads it with spaces: "       6"
echo "size: $((size)) bytes"   # size: 6 bytes  ($(( )) drops the spaces)

if stat -c %s small.txt >/dev/null 2>&1; then
    echo "GNU stat"
    file_size() { stat -c %s "$1"; }
    file_mtime() { stat -c %Y "$1"; }   # seconds since 1970
else
    echo "BSD stat"
    file_size() { stat -f %z "$1"; }
    file_mtime() { stat -f %m "$1"; }
fi

TZ=UTC touch -t 202401021530 small.txt   # set the time: 2024-01-02 15:30 UTC
echo "size:  $(file_size small.txt)"      # size:  6
mtime=$(file_mtime small.txt)
echo "mtime: $mtime"                      # mtime: 1704209400
TZ=UTC printf 'date:  %(%Y-%m-%d %H:%M)T\n' "$mtime"   # date:  2024-01-02 15:30

touch new.txt   # now
if [[ new.txt -nt small.txt ]]; then
    echo "new.txt is newer"
fi
age=$(($(date +%s) - mtime))
echo "small.txt is $((age / 86400 / 365))+ years old"

# ls -l small.txt | awk '{print $5}'   # PITFALL: works until a user or group
#     # name has a space, or the date format changes with the locale; ls
#     # output is meant for people, not for scripts

# TRY IT: run `stat small.txt` in your shell and compare its output on macOS
# and Linux.
