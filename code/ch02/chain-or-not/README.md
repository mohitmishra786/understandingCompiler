# Two loops for the model

## Question

One loop multiplies all numbers of an array together. The other multiplies
each number by the same factor. Both have one multiplication in each round.
How many cycles does a round take, according to the model of LLVM?

## Hint

Which of the two multiplications needs the result of the previous round?

## Explanation

`llvm-mca` reads assembly and simulates how a given processor would start and
finish the instructions. It assumes that all data is in the nearest cache and
that every jump is guessed right.

In `product_of` each multiplication needs the previous product. The rounds
form a chain, and a round costs the latency of one multiplication. In
`scale_all` the rounds are independent. Many of them are in progress at the
same time, and a round costs only its share of the processor's units.

The number of instructions tells nothing about this. The model reports it as
"Block RThroughput", which ignores the chain, next to "Total Cycles", which
includes it. When the two disagree, there is a chain.

## Answer

As many cycles as a multiplication takes for `product_of`, and about one for
`scale_all`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNUMtqwzAQ%2FJVlT3nYULvQFqf%2Bhn5AHIJYy0agaI0eOdTk3ytVdptCDl0dpJ3dGQ0zo5POKTYOm%2BOMqsemKlALMwYxSmyQsEDHwVJqBs3Cw2S5D%2BTPPGwoEj1keCcK0GxGIA7GbzszdwZi%2FSFBC9VhwdnC5pugIvp0iNd75sbnfr%2FNW6lW7q4FcVSnhW%2BlD9aswwjeOtOZK6seHAktz0LrzSNrxWJpEOTZ3hn9t6HkIrnJCvnrmBPxZVJa2t8skShlWT9Xb3HOk89JY%2FlRQzkYLq8yKahPmdtgLGtdaubJQel831L1irdiVRurl%2FqxkLdS3qv9cE%2FxfAHjxZws)
