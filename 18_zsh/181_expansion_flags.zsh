#!/usr/bin/env zsh
# 181: Expansion flags and modifiers
#
# zsh can change a value as it expands it. Flags go in parentheses at the
# start, ${(U)name}; several can be combined, ${(on)nums}. Modifiers go after
# a colon at the end, ${file:t}, and pick apart file paths. Together they
# replace many small calls to tr, sort, basename and dirname.
#
# Run: ./run 181

name="hello world"
print ${(U)name}           # HELLO WORLD   (bash: ${name^^})
print ${name:u}            # HELLO WORLD   (:u, the modifier form, does the same)
print ${(C)name}           # Hello World   (capitalize each word)
loud=QUIET
print ${(L)loud}           # quiet         (bash: ${loud,,})

# s:x: splits on x, j:x: joins with x. Any character can stand
# in for the colons, such as s/,/.
csv="red,green,,blue"
parts=(${(s:,:)csv})       # unquoted: the empty field is dropped
print $#parts              # 3
parts=("${(@s:,:)csv}")    # quoted, with @: empty fields are kept
print $#parts              # 4
print ${(j:-:)parts}       # red-green--blue

# f splits on newlines: one element per line of a command's output.
lines=(${(f)"$(printf 'first line\nsecond line\n')"})
print $#lines              # 2
print $lines[2]            # second line

# o sorts, O sorts in reverse, n makes it numeric, u removes duplicates.
nums=(10 9 2 33 9)
print ${(o)nums}           # 10 2 33 9 9: sorted as text
print ${(on)nums}          # 2 9 9 10 33
print ${(Ou)nums}          # 9 33 2 10: unique, reverse text order

# Modifiers for paths.
file=/home/ada/notes/report.txt.gz
print ${file:t}            # report.txt.gz      tail       (bash: ${file##*/})
print ${file:h}            # /home/ada/notes    head       (bash: ${file%/*})
print ${file:r}            # /home/ada/notes/report.txt   remove one extension
print ${file:e}            # gz                 extension  (bash: ${file##*.})
print ${file:t:r:r}        # report             modifiers can be chained

# path=/tmp/x.txt   # PITFALL: lowercase path is zsh's array form of PATH.
#                   # Setting it breaks PATH: ls is then "command not found".

# TRY IT: glob qualifiers take modifiers too. In a folder of .txt files,
# print *.txt(:r) lists their names without the extension.
