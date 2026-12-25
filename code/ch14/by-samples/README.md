# A profile without counters

## Question

Counters make a program slow, so nobody wants them in the real one. Can you learn the
same by looking from outside?

## Hint

Interrupt the program often, and write down where it was.

## Explanation

`perf record` interrupts, `perf script` tells the line of each sample, and `lines.awk`
counts them. The result is a text file that Clang reads with `-fprofile-sample-use`.

The usual tools for this need a record of the last jumps from the processor. The
machines behind GitHub Actions do not offer that, so this example uses plain samples.

## Answer

Yes, with less exact numbers.
