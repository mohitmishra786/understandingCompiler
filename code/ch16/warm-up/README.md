# The first round is different

## Question

A program fills 1 MB again and again. Why does the first round take so much longer?

## Hint

Who has put the memory there?

## Explanation

`malloc` only reserves addresses. When the program touches a page of 4 kB for the first time,
the processor finds nothing behind the address and calls the operating system, which looks for
free memory, clears it, and returns. After the first round all pages are there.

## Answer

The first round pays for 256 pages. Leave the first rounds out, or measure them on purpose.
