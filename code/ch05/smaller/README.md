# The smaller of two numbers

## Question

How do you select one of two numbers without a jump, using only operations on
bits?

## Hint

`-(a < b)` is either 0 or -1. Which bits do these two numbers have?

## Explanation

0 has only zeros and -1 has only ones. So `-(a < b)` is a mask that keeps
everything or nothing.

`a ^ b` has a one at each place where the two differ. Applied to b it gives a,
and with 0 in its place b stays b. So `b ^ ((a ^ b) & mask)` is a if a is
smaller, and b otherwise.

The processor has an instruction for this purpose, `cmov`. The compiler uses it
for the simple form `a < b ? a : b`, and also for `std::min` in C++. GCC 16.2
and Clang 23.1.8 recognize the version with bits as well and write the same
`cmov`. So the trick is good to know when you read old code, and it is not a
way to help a compiler.

## Answer

With a mask made of the comparison. The simple form gives the same code and is
easier to read.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9kNFKxDAQRX9lGEFS2oKNoBJXffAD%2FACzLkkaaqCdliRFofTfTVwW60vzMJMhN5d7ZsFgQ3AjBRTvC7oWRVNhr6ibVWdRoMEKwzh7kwdHEcKg%2Bt56lu%2Bqgtx0IWmRBOl4G2dPoOAAGl5SF6AfJa2SJG1%2Bn75c%2FDxpF8O%2Bj4YPYEylqgu4hpr9GhfF2TJFM%2BMwuWT4Fx9N19zx9DRO8cyF9RuHOsT2yTT3uFYXncmY%2FLZ52BEfL3L%2Bfytlud3LlSPTz62Fg%2Bq70Se24TkT2%2B9oE4XEV4mwxTfTtA%2BeAggxOGJJoXdxd2jLkt9khOP6Awtimcw%3D)
