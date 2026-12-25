# What a level turns on

## Question

`gcc -Q --help=optimizers -O2` lists the options that `-O2` switches on. Can we name all of
them instead of `-O2`?

## Hint

Try it with `rain.c`, and count the instructions that use the stack.

## Explanation

`flags.sh` prints the options of a level. A level is more than their sum. Without a level
GCC does not run most of its passes at all, and an option can only change a pass that runs.
Some decisions ask for the level itself and have no option.

`which.sh` goes the other way. It starts with `-O2` and all options that `-O3` adds, and drops
each one that is not missed. What is left is the reason why the two levels give different code
for this file.

## Answer

No. The list tells what a level contains, but it cannot replace the level.
