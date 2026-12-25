# Size against time

## Question

A program counts the words of a text. Which level makes it smallest, which one fastest, and
is one of them both?

## Hint

Most of the time goes into a few loops that wait for memory and for branches.

## Explanation

`times.sh` builds the program at each level and prints the size and three times: the
shortest, the median and the longest of 21 runs. The text is written by `text.awk`, so it is
the same on every machine.

## Answer

It depends on the compiler and the machine. The step from `-O0` to `-O1` is large. All steps
behind it are small, in both directions.
