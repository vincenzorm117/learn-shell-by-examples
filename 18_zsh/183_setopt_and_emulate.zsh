#!/usr/bin/env zsh
# 183: setopt and emulate
#
# Most of zsh's differences from bash are options that you can turn on and
# off with setopt and unsetopt (like bash's shopt). emulate sets many options
# at once to act like sh or ksh, the closest to bash. Inside a function,
# emulate -L and setopt localoptions undo the change when the function
# returns, so the rest of your script or your shell is not affected.
#
# Run: ./run 183

count() { print "$# argument(s)" }
words="a b c"
fruits=(apple banana cherry)

count $words                # 1 argument(s): zsh does not split
setopt sh_word_split        # split unquoted variables, as bash does
count $words                # 3 argument(s)
unsetopt sh_word_split

# Option names ignore case and underscores: SH_WORD_SPLIT, shwordsplit and
# ShWordSplit are the same. A "no" in front turns one off: setopt no_nomatch.
# $options shows whether an option is on.
print "ksh_arrays is $options[ksh_arrays]"    # off

like_ksh() {
    emulate -L ksh          # -L: these settings end when the function returns
    print ${fruits[0]}      # apple: ksh counts from 0, as bash does
    count $words            # 3 argument(s): and splits words
}
like_ksh
print $fruits[1]            # apple: back to zsh rules after the function
count $words                # 1 argument(s)

quiet_glob() {
    setopt localoptions null_glob   # localoptions: undo at return
    local files=(/no/such/folder/*.txt)
    print "found $#files files"     # found 0 files: no error
}
quiet_glob

# A good habit for zsh functions you share: start them with emulate -L zsh,
# so they work the same whatever options the user's .zshrc turned on.

# To run an old sh script from zsh, `emulate sh -c 'source old.sh'` works, but
# for a bash script the simplest answer is still: bash old.sh

# setopt ksh_arrays   # PITFALL: for the rest of the script $fruits gives only
#                     # "apple", and "$fruits[1]" is the text "apple[1]".

# TRY IT: type `setopt` in a zsh prompt to list the options your startup
# files turned on.
