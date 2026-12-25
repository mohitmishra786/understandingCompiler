# Four loops that stay as they are

## Question

GCC and Clang can tell why they do not vectorize a loop. What do they say about
these four?

## Hint

For each loop ask: could you do four rounds at once and be sure of the result?

## Explanation

- `total` adds floats. Another order of the additions gives another rounding.
- `first_empty` stops at a number that nobody knows before. A vector load could read
  behind the end of the array.
- `levels` calls a function that is in another file. It takes one number.
- `distance` follows a chain. The next index is known only after a load.

`-fopt-info-vec-missed` is the option for GCC, and `-Rpass-missed=loop-vectorize`
together with `-Rpass-analysis=loop-vectorize` for Clang.

## Answer

Rounding, an unknown end, a call and a chain.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNUltugzAQvMrK%2FeGVpqRSWyUhV%2BgBQlRRY4IlsJG9pFQod68XiELafsR8GM%2FO7oy92zMrrJVaWbbe90zmbB1HrMrUsc2Ogq0ZZxGzujWcDg9S8arNBWzrDMvHcpeqXLeflYBKnETlTYfO38AyAKkgUxpLYaCQDg6WqUpVUekMATVmlcedLsKIBF3kMhCUn6o%2BVeDWGLBtDQk8bSZMG%2FCIJwfQbVtQbgtDfyTQopQwgW4vD1OaEdgaRQEHnMkH1Siksfgh6ga%2FJy%2BEBlZkaP%2B6uUdZFuAN6U4aEsebxWY%2B5K2tRXxxddIyHx%2FTXl7zv4e5x0o3WJg6Qwd%2FfvVcWswUF%2FN7K9HhqFUYXV%2FlCLEoGjvrw1dJLfWICDu6J%2FRX6QFNgOrt6f%2FShaE3VCgMJ%2BR82x6KjS7d2HFdN07EXEeT8WP8snIh3eA4s2zx%2FgwLi3nC41d2ji48TiO8eo7ffpFXM%2FLBfT9ooOzY)
