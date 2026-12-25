# The name that made a program slow

## Question

A program makes 512 numbers louder. Can its speed depend on the length of a variable in the
environment, which it never reads?

## Hint

Where on the stack does the target lie? And how long is a vector?

## Explanation

The environment lies on the stack above everything else. A longer one moves all local arrays
down. Clang and GCC place a local array at a multiple of 16 bytes. `louder` was compiled for
vectors of 32 bytes. If the array begins 16 bytes behind a multiple of 32, every second store
crosses the border of a cache line, and such a store has to touch two lines.

`setarch -R` turns off the random place of the stack, so that only the variable moves it.

## Answer

Yes. The code is the same, only the place of the array has changed.
