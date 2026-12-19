#!/usr/bin/env zsh
# 184: Startup files and autoload
#
# zsh reads up to four files from your home folder when it starts, and which
# ones depends on the kind of shell:
#   .zshenv    every zsh, even scripts: keep it tiny (a few exported variables)
#   .zprofile  login shells, before .zshrc (like bash's .bash_profile)
#   .zshrc     interactive shells: aliases, prompt, completion, autoloads
#   .zlogin    login shells, after .zshrc (rarely needed)
# On macOS every new Terminal window is a login shell, so it reads all four.
# Setting ZDOTDIR makes zsh look in another folder, which lets this lesson
# watch it happen without touching your real files.
#
# Run: ./run 184

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

for file in .zshenv .zprofile .zshrc .zlogin; do
    print "print '  read $file'" > $dir/$file
done

# -d skips the system-wide files in /etc, so that only ours print anything.
print "a script (zsh -c):"
ZDOTDIR=$dir zsh -d -c 'print "  running"'           # .zshenv only
print "an interactive shell (zsh -i):"
ZDOTDIR=$dir zsh -d -i -c 'print "  running"'        # .zshenv .zshrc
print "a login shell (zsh -l -i), like a new macOS Terminal window:"
ZDOTDIR=$dir zsh -d -l -i -c 'print "  running"'     # all four

# autoload: a function can live in a file of its own, named after it, in one
# of the folders listed in $fpath. autoload only notes its name; zsh reads the
# file the first time the function is called. This keeps .zshrc fast.
mkdir $dir/functions
print 'print "hello, $1, from an autoloaded function"' > $dir/functions/greet
fpath=($dir/functions $fpath)
autoload -Uz greet         # -U: ignore your aliases, -z: zsh style
greet Ada                  # hello, Ada, from an autoloaded function

# zsh comes with many such functions. zmv renames files by pattern: each
# (...) in the pattern is available as $1, $2, ... in the new name.
autoload -Uz zmv
mkdir $dir/photos && cd $dir/photos
touch "beach day.jpeg" "city trip.jpeg"
zmv -n '(*) (*).jpeg' '$1_$2.jpg'    # -n: only show what it would do
zmv '(*) (*).jpeg' '$1_$2.jpg'
print -l *                            # beach_day.jpg city_trip.jpg

# In your .zshrc, the usual way to use zmv is: autoload -Uz zmv

# zmv (*).jpg '$1.png'   # PITFALL: zsh expands the unquoted pattern itself,
#                        # so zmv gets a plain name with no (...) and $1 is
#                        # empty: a.jpg becomes the hidden file .png. Always
#                        # quote the pattern.

# TRY IT: run `print -l $fpath` to see where zsh looks for functions.
