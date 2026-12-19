#!/usr/bin/env zsh
# 177: Zsh for bash users
#
# zsh has been the default shell on macOS since 2019, and many Linux users
# choose it too. Most of what you know from bash works unchanged: variables,
# if, for, [[ ]], functions, pipes, redirects. This section covers what is
# different. Its lessons are .zsh files, and ./run starts them with zsh.
#
# Run: ./run 177

print "this is zsh $ZSH_VERSION"   # bash: $BASH_VERSION

name="world"
if [[ $name == w* ]]; then          # [[ ]] works as in bash
    print "hello, $name"
fi

# print is zsh's own echo, with more options.
print -l one two three              # -l: one argument per line
print -n "no newline"; print " <- still on the same line"
print 'a\tb'                        # print reads \t as a tab...
print -r 'a\tb'                     # ...unless -r (raw) is given
echo 'a\tb'                         # zsh's echo reads escapes too; bash's does not
print -u2 "a message on stderr"     # the same as: print "..." >&2

# printf behaves the same in both shells, so it stays the portable choice.
printf '%s\n' 'a\tb'

# [ "$name" == world ] && print yes   # PITFALL: "zsh: = not found". zsh reads
#                                     # a word starting with = as =command (the
#                                     # path of a command). Use = or [[ ]].

# TRY IT: run `zsh -f` to get a plain zsh prompt that skips all startup files,
# try a few commands, then type exit.
