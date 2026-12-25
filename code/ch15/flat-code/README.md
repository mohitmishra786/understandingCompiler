# When there is too much code

## Question

Small code needs less room in the instruction cache. Can `-Os` be faster than `-O2` in a
program that is much larger than this cache?

## Hint

Each function here runs once in each round, so nearly every line of code has to be loaded
again. That is the best case for small code.

## Explanation

`make.awk` writes a program with as many functions as you like. Each has a short loop, two
divisions by a constant and a branch. `times.sh` builds it at five levels.

`-Os` saves bytes with instructions that are slower, such as a real division. To win, the
saved loading must be worth more than that.

## Answer

Measure it. On the machines of the book it was not faster.
