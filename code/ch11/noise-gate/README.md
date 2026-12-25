# Only the quiet ones

## Question

A loop changes only some of its numbers. How can a vector do that?

## Hint

Example `four-at-once` in chapter 10 chose with a mask.

## Explanation

Each lane needs a decision of its own. With SSE2 there is no store for some of the
lanes. GCC 16.2 leaves the loop alone, and Clang 23.1.8 compares four numbers at
once and then handles each of them with a jump.

AVX2 has `vpmaskmovd`, which stores only the lanes that a mask allows. AVX-512 has
registers for masks (`k1`), and nearly every instruction can use one.

Why does nobody simply write back the old values? In another thread they could have
changed in between. `gate_always` writes every sample in its source, so for this
version the compiler may do it, and SSE2 is enough.

## Answer

With a mask, and with instructions that respect it.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVkd1OwzAMhV%2FFytXWNSr9UZk6Kh6BB1gnFKVpiZQ5JUkHqNq7k66sgwlp4Fwk9rGPPjkDscJaqdGSYjsQWZMiDoli2PasFaQgnITE6t7wMTloWUPLnFhIdBD4OtYhKI0tYAhj7bWXwi0rHCoEH402sDjpEkq42%2FjrAdBfq9Vy6hhDNrA4eW3lzutnD%2FgWs1xenhFkmwqPFVY4gz0z9cY%2B7A0%2BiAKwThthgSkFQfRP4N9ovrjh8QcgFHM6sfp1cr3vpBLmsnLC%2BbjyJI3XXtedmz6E0KcEaIOa9mi0UlRp3Vmge2b4S%2Fm%2Bzmme0UMK1Lq65PE9OYZnvzbOkyur9How%2B%2Fvg3Lfz5xMa%2Fa1n)
