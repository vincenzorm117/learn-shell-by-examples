#!/usr/bin/env bash
# 149: Matching in subfolders with **
#
# With `shopt -s globstar` (bash 4.0 and newer), ** matches any number of
# folders, including none. **/*.sh finds .sh files at any depth, which often
# replaces a call to find. Without the option, ** is the same as *.
#
# Run: ./run 149

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1
mkdir -p src/lib/util docs
touch build.sh src/main.sh src/lib/str.sh src/lib/util/math.sh docs/guide.md

echo **/*.sh   # globstar is off: only one level deep, so: src/main.sh

shopt -s globstar
for f in **/*.sh; do
    echo "script: $f"
done
# script: build.sh
# script: src/lib/str.sh
# script: src/lib/util/math.sh
# script: src/main.sh

echo src/**/   # with a trailing /, only folders: src/ src/lib/ src/lib/util/

scripts=(**/*.sh)
echo "${#scripts[@]} scripts"   # 4 scripts

# The same with find. Its output is not sorted, so sort it.
find . -name '*.sh' | sort

# TRY IT: add `shopt -s dotglob` and a file .hidden/x.sh, then run it again.
