#!/usr/bin/env bash
# 024: Brace expansion
#
# {a,b,c} and {1..5} write out several words for you. Brace expansion only
# generates text: it does not look at files, so the words need not exist. It
# happens before anything else, which means variables cannot be used inside
# the braces.
#
# Run: ./run 24

echo {red,green,blue}         # red green blue
echo file{1,2,3}.txt          # file1.txt file2.txt file3.txt
echo {1..5}                   # 1 2 3 4 5
echo {5..1}                   # 5 4 3 2 1
echo {a..e}                   # a b c d e
echo {0..20..5}               # 0 5 10 15 20: a step
echo {01..10}                 # 01 02 ... 10: zero-padded
echo {x,y}{1,2}               # x1 x2 y1 y2: every combination
echo config{,.bak}            # config config.bak: an empty choice
echo "{a,b}" '{1..3}'         # quoted: no expansion

n=3
echo {1..$n}                  # {1..3}: braces come before variables (lesson 027)

# echo {a, b}   # PITFALL: prints "{a, b}": the space splits it into two
#               #   words, so there is no brace expression to expand

# TRY IT: what does cp notes.txt{,.bak} do? Put echo in front to see the
# command before you run it.
