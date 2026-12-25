# One time is no time

## Question

We measure the same work 10,000 times. How often does the same number come out?

## Hint

Take two kinds of work: one that stays in the registers, and one that waits for memory.

## Explanation

The first work is a chain of multiplications. No other program can slow down a register, so
nearly all times lie close together. The second one walks through 16 MB. Its lines come from a
cache that other programs use too, and its times are spread out.

The program sorts the times and counts how many are 0%, 1%, 2% ... slower than the fastest.

## Answer

It depends on the work. A time without its spread says little.
