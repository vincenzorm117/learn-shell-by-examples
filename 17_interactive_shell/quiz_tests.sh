# Tests for quiz 17. Run them with ./quiz 17 (no need to read this file).

_my_function() { :; }

test_c01_kind_of() {
    check_output "keyword" kind_of if
    check_output "builtin" kind_of cd
    check_output "function" kind_of _my_function
    check_output "file" kind_of ls
    check_output "not found" kind_of no-such-command-here
}

test_c02_have() {
    check_ok have ls
    check_ok have cd
    check_fails have no-such-command-here
    check_output "" have ls
}

test_c03_find_in_path() {
    mkdir "first dir" second
    printf '#!/bin/sh\n' >"second/tool"
    printf '#!/bin/sh\n' >"first dir/tool"
    chmod +x "second/tool"
    printf '#!/bin/sh\n' >"second/other"
    chmod +x "second/other"
    local PATH="$PWD/first dir:$PWD/second:$PATH"
    # first dir/tool is not executable, so the one in second wins.
    check_output "$PWD/second/tool" find_in_path tool
    chmod +x "first dir/tool"
    check_output "$PWD/first dir/tool" find_in_path tool
    check_fails find_in_path no-such-command-here
}

test_c04_path_prepend() {
    local PATH=/usr/bin:/bin
    path_prepend "/opt/my tools"
    check_var PATH "/opt/my tools:/usr/bin:/bin"
    path_prepend /bin
    check_var PATH "/opt/my tools:/usr/bin:/bin"
    path_prepend /usr
    check_var PATH "/usr:/opt/my tools:/usr/bin:/bin"
}

test_c05_is_alias() {
    alias ll='ls -l'
    check_ok is_alias ll
    check_fails is_alias ls
    check_fails is_alias _my_function
    check_output "" is_alias ll
}

test_c06_shell_mode() {
    check_output "script" shell_mode
    # A new interactive bash, with a HOME and no history file of its own.
    check_output "interactive" env HOME="$PWD" HISTFILE= "$BASH" --norc --noprofile -i -c \
        "$(declare -f shell_mode); shell_mode" 2>/dev/null
}

test_c07_show_prompt() {
    mkdir "my proj"
    cd "my proj" || return 1
    check_output "in my proj> " show_prompt 'in \W> '
    check_output "a\\b" show_prompt 'a\\b'
    check_output "plain" show_prompt plain
}

test_c08_complete_from() {
    check_output $'start\nstop' complete_from st start stop restart
    check_output "restart" complete_from re start stop restart
    check_output "" complete_from x start stop
    check_output $'start\nstop' complete_from "" start stop
}

test_c09__todo_complete() {
    COMP_WORDS=(todo d) COMP_CWORD=1
    _todo_complete
    check_eq "done" "${COMPREPLY[*]}" "COMPREPLY for: todo d"
    COMP_WORDS=(todo "") COMP_CWORD=1
    _todo_complete
    check_eq "add done list" "${COMPREPLY[*]}" "COMPREPLY for: todo (empty word)"
    COMP_WORDS=(todo done 2) COMP_CWORD=2
    _todo_complete
    check_eq "2" "${COMPREPLY[*]}" "COMPREPLY for: todo done 2"
    COMP_WORDS=(todo add x) COMP_CWORD=2
    _todo_complete
    check_eq "" "${COMPREPLY[*]}" "COMPREPLY for: todo add x"
}
