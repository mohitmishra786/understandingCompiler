# A program that stops on another computer

## Question

`meters.c` is built with `-march=x86-64-v4`. What happens on a processor without AVX-512?

## Hint

The compiler asks nothing, and the program asks nothing.

## Explanation

The processor finds bytes that mean nothing to it, and tells the operating system. This
stops the program with the signal `SIGILL`, for "illegal instruction". The program has
printed its first line before that. The error appears only when the instruction is reached.

## Answer

It starts, and it crashes at the first new instruction.
