# A loop that has to end

## Question

`until_one` returns only when `n` is 1. What does the compiler make of it?

## Hint

What is the only number that it can return?

## Explanation

If the loop ends, the result is 1. Nobody has proved that it ends for every number,
and for 0 it does not. C and C++ allow a compiler to assume that a loop without
visible effects ends. Clang 23.1.8 does so for C and C++, and GCC 16.2 for C++. They
return 1 without a loop.

Rust does not assume it. In Rust an endless loop is a legal program, and rustc keeps
the loop.

## Answer

It may become `return 1`, even for 0.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq9ku9KwzAUxV%2FlekXY7IZNCiqV6gcfwAdYRtEsq4XutiQNCqPvbtKuLnX%2B%2BWag3ObmkJ7fud2jUcaUNRlMV3ssN5iyBVbPVNjnQmGKEhdoaqul31gyZUFqA5bassprUrPPFs0F7QWBW2%2BvZaVgRnCWAZsPPb8IMvdcAIcHSODSvUfAIHX1CvjdoNOqtZqA3LYT5D4u613jrtNHgygLds3dUd20g3NcPnFYmnaTSXaD3WLUSQ%2FCE3b7i3g9yvmUO4pCcvXeKmdL4KNAOI0hl00TRuHcC%2Fpb9m%2BJnQbW80cRj8HFEaSQTFLQ1rRhDI19gS0F49%2FZFigFm%2FA5LO99hQnSQDT2RqRye6DK%2BsMArQNVGeVaPSF0B8ZuKNQjCjpfUZ3vnM1KrQV5U5P5hA5zbWbfGzxC%2BEH8GJ1mLI7jLz%2BQD2zdfQAm8Pk3)
