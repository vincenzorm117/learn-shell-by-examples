#!/usr/bin/env bash
# 135: Does a tool exist? command -v
#
# A script that needs jq, curl or git should check for it at the start and
# say so clearly, rather than fail halfway with "command not found".
# `command -v name` prints how name would be found and succeeds, or prints
# nothing and fails. It is built into every POSIX shell; avoid `which`, which
# is a separate program whose output and status vary between systems.
#
# Run: ./run 135

command -v ls                         # a path, such as /bin/ls
command -v cd                         # cd: a builtin is listed by name
command -v no_such_tool_here || echo "no_such_tool_here: not found (status $?)"

# The usual check: hide the output, use the status.
if command -v git >/dev/null; then
    echo "git is installed"
else
    echo "git is not installed"
fi

# Check everything up front, and list all that is missing at once.
require() {
    local missing=() tool
    for tool in "$@"; do
        command -v "$tool" >/dev/null || missing+=("$tool")
    done
    if ((${#missing[@]} > 0)); then
        echo "missing tools: ${missing[*]}" >&2
        return 1
    fi
}
require sort awk && echo "sort and awk are here"
require sort not_a_real_tool also_not_real || echo "cannot go on (here the script would exit)"

# Choose between tools. sha256sum is the Linux name; macOS has shasum -a 256.
if command -v sha256sum >/dev/null; then
    hash_cmd=(sha256sum)
else
    hash_cmd=(shasum -a 256)
fi
printf 'hello\n' | "${hash_cmd[@]}" | cut -c1-16

# type -t tells you what KIND of command a name is.
type -t ls; type -t cd; type -t require

# if which jq; then   # PITFALL: prints the path to stdout, and some old `which` versions succeed even when nothing is found

# TRY IT: add jq to the first require line. Is it installed here?
