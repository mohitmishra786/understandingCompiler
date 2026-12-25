# Eight prices

## Question

How many additions does it take to raise eight prices by the same amount?

## Hint

A register of 128 bits has room for four numbers of 32 bits.

## Explanation

`paddd` adds four pairs of numbers at once. Each pair has its own 32 bits of the
register, and nothing is carried from one to the next.

First the amount has to be in all four places. `movd` puts it into the lowest one,
and `pshufd` copies it to the others. Then each group of four is loaded, added and
stored. With AVX2 (`-march=x86-64-v3`) the registers have 256 bits, and one
addition is enough.

## Answer

Two with SSE2, and one with AVX2.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9T0EOgjAQ%2FMpmTxIgsWCQgLzBB1AOWCpuAi1pgWgIf7fIwYtx9jCZ7Exmd0ErrSWtLGblgtRgxgLsatVOdSsxQ4EBWj0ZsYlZUwOmJisPpEYYDAlZplUAm7q9PK4WrsDhrg18LAQFHHNHF0gd%2Bb63GzbscarAL1w452rlyrUJ3Q%2FUSfO9CEXLksit9DDup2J4jSC0Y1MIdsY1%2BO%2FrayMexTNNwuQUzvGvoNhejmKW%2Fmmp3LwBY7NbZQ%3D%3D)
