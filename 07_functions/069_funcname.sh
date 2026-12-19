#!/usr/bin/env bash
# 069: FUNCNAME: which function is running
#
# $FUNCNAME is the name of the function that is running. It is really an
# array: ${FUNCNAME[1]} is the function that called it, and so on, up to
# "main" for the script itself. This is handy in log and error messages.
#
# Run: ./run 69

log() {
    echo "[${FUNCNAME[1]}] $*"      # [1]: the function that called log
}

load_config() {
    log "loading the config"
}

save_file() {
    echo "I am $FUNCNAME"
    log "saving"
}

load_config
save_file
log "from the top level"           # the caller is "main"

# Print the whole chain of calls.
where_am_i() {
    echo "call chain: ${FUNCNAME[*]}"
}
a() { b; }
b() { where_am_i; }
a

# TRY IT: in where_am_i, also print ${BASH_LINENO[0]}, the line it was called from.
