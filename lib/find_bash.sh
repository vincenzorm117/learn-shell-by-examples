# Sourced by ./run, ./quiz and tools/verify (POSIX sh).
#
# The course needs bash 4 or newer. macOS ships bash 3.2 as /bin/bash, so look
# for a newer one: $COURSE_BASH first, then the usual Homebrew places, then
# whatever `bash` is on the PATH.

find_bash() {
    for candidate in "${COURSE_BASH:-}" /opt/homebrew/bin/bash /usr/local/bin/bash "$(command -v bash 2>/dev/null)"; do
        [ -n "$candidate" ] && [ -x "$candidate" ] || continue
        if "$candidate" -c '[ "${BASH_VERSINFO[0]}" -ge 4 ]' 2>/dev/null; then
            printf '%s\n' "$candidate"
            return 0
        fi
    done
    echo "This course needs bash 4 or newer, and only an older one was found." >&2
    echo "On macOS: brew install bash   (or set COURSE_BASH=/path/to/bash)" >&2
    return 1
}
