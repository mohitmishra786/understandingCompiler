# Four ways to write one loop

## Question

A sum with `for`, with `while`, with a moving pointer and with `do`: which of
them gives the fastest loop?

## Hint

What must one round do in each version? What must be tested before the first
round?

## Explanation

Each round loads a number, extends it to 64 bits, adds it, moves on, and asks
whether to go back. The spelling of the loop adds nothing to this list.

A `for` or `while` loop asks its question before each round. A compiler turns
this around: it asks once in front of the loop, and then at the end of each
round. This saves one jump per round. The loop with `do` has this form from
the start and has no test in front, so it is wrong for an empty array.

GCC also replaces the counter by the address of the element, which is what
`sum_walk` does by hand. Only in `sum_do` it keeps the counter.

## Answer

None. Each round has five instructions. `sum_do` lacks the first test,
because its author promised that it is not needed.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdUttOwzAM%2FRUrT1svbB0SoEL5hX3AOqEpzUpE5kRJCoKq%2F47TdtCHbYg5D4l9fJyjI7fMCeekRsfyTctkxfIsYWqHdbOrBcsZZwlzurE8JEpjDa45vOy1nXEieZDoITIJ9BDOS2xLBIpjKxSwfBxKRIJZX5d9la4nQLrieD50hAicuACzkduRZ4VvLAaACl2JJf7o%2BHiVSvxDSTJ%2BPSA9G2a9jDm0lzSEIJ1j1v0tbKfernRowhJYEWogDjYZkkkFepzyKzJn3VpEsEb12U9HeIblDUSLidZKX%2B1gpS%2BZNvobx4PDZwTSgnF9MNRqf5eQ8Tq7WxGkjR%2B2k6XrFaR71Km3QqTvgntt5ZeA1Pmq4Nk965Ijl4cFXt1mD6cHTLghbdBqpVKltXGTaVs632kK9B0%3D)
