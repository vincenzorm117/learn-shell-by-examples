#!/usr/bin/env bash
# 173: Startup files
#
# A login shell (the first one when you log in, and every new window of the
# macOS Terminal) reads ~/.bash_profile. An interactive shell that is not a
# login shell (a new tab on most Linux desktops, or typing `bash`) reads
# ~/.bashrc. A script reads neither. The usual setup: put everything in
# ~/.bashrc, and have ~/.bash_profile source it.
#
# Run: ./run 173

# Your real dotfiles are never touched: we make a fake HOME and start fresh
# shells with only that HOME and a PATH (env -i clears everything else).
home=$(mktemp -d)
trap 'rm -rf "$home"' EXIT
echo 'echo "  read ~/.bash_profile" >>"$HOME/log"' >"$home/.bash_profile"
echo 'echo "  read ~/.bashrc" >>"$HOME/log"' >"$home/.bashrc"

try() {   # try DESCRIPTION BASH-OPTIONS...
    : >"$home/log"
    # 2>/dev/null hides "no job control in this shell": there is no terminal.
    env -i HOME="$home" PATH="$PATH" "$BASH" "${@:2}" -c true </dev/null 2>/dev/null
    echo "$1:"
    cat "$home/log"
}
try "a script (not interactive, not login)"
try "interactive (bash -i)" -i
try "login (bash -l)" -l
try "interactive login" -i -l
# a script (not interactive, not login):
# interactive (bash -i):
#   read ~/.bashrc
# login (bash -l):
#   read ~/.bash_profile
# interactive login:
#   read ~/.bash_profile

# The fix for the last case: let ~/.bash_profile read ~/.bashrc.
echo '[[ -f ~/.bashrc ]] && . ~/.bashrc' >>"$home/.bash_profile"
try "interactive login, after the fix" -i -l
#   read ~/.bash_profile
#   read ~/.bashrc

# How a shell can tell what it is:
[[ $- == *i* ]] && echo "interactive" || echo "this script is not interactive"
shopt -q login_shell && echo "login shell" || echo "not a login shell"

# Notes:
# - A login shell also reads /etc/profile first. If ~/.bash_profile does not
#   exist, it tries ~/.bash_login, then ~/.profile.
# - Since macOS 10.15 the default shell is zsh, which reads ~/.zshrc instead
#   (section 18). Check yours with: echo $SHELL
# - After changing ~/.bashrc, run `source ~/.bashrc` or open a new window.

# echo "Welcome!" in ~/.bashrc   # PITFALL: scp and rsync start a shell on the
#     # other machine that may read ~/.bashrc; the extra output breaks them

# TRY IT: in your terminal run `shopt login_shell`, then `bash`, then again.
