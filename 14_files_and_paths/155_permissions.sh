#!/usr/bin/env bash
# 155: Permissions
#
# Every file has read, write and execute bits for its owner (u), its group (g)
# and everyone else (o). chmod changes them, with letters (u+x, go-w) or with
# octal digits (r=4, w=2, x=1, so 7=rwx, 6=rw-, 5=r-x, 4=r--). The tests -r,
# -w and -x ask what you yourself may do. umask removes bits from new files.
#
# Run: ./run 155

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1

# The first 10 characters of ls -l are the type and the bits.
mode() { ls -ld "$1" | cut -c1-10; }

printf '#!/bin/sh\necho hi from the tool\n' >tool.sh
chmod 644 tool.sh
echo "$(mode tool.sh) tool.sh"   # -rw-r--r-- tool.sh
[[ -x tool.sh ]] || echo "not executable yet"
chmod u+x tool.sh
echo "$(mode tool.sh) tool.sh"   # -rwxr--r-- tool.sh
[[ -x tool.sh ]] && ./tool.sh    # hi from the tool

chmod go-r tool.sh               # take read away from group and others
echo "$(mode tool.sh) tool.sh"   # -rwx------ tool.sh

# umask lists the bits that new files do NOT get. 022 is a common default:
# no write for group and others. Change it in a subshell to keep it local.
echo "umask here: $(umask)"
(
    umask 077
    touch secret.txt
    mkdir secret_dir
)
echo "$(mode secret.txt) secret.txt"   # -rw------- secret.txt
echo "$(mode secret_dir) secret_dir"   # drwx------ secret_dir
# Files start from 666 and folders from 777, before the umask is applied.
# On a folder, x means "may go into it", and r "may list it".

# chmod 777 file   # PITFALL: anyone on the machine can now change it
# Note: root passes -r and -w tests for every file, whatever the bits say.

# TRY IT: chmod 000 tool.sh, then try ./tool.sh and cat tool.sh.
