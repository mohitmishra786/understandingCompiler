# One tenth in 32 bits

## Question

The listing of `x / 10` multiplies by 3435973837 and shifts by 35. Where do
the two numbers come from?

## Hint

Divide 2 to the power of 35 by 10.

## Explanation

2^35 / 10 is 3435973836.8, and the next whole number is 3435973837. Ten times
this is 2^35 + 2, so the excess is 2.

The rule for 8 bits was: the result is right as long as `x * excess < 2^s`. The
largest x is just below 2^32, and 2^32 * 2 = 2^33 is less than 2^35. So no
input can go wrong. With a shift of 34 the multiplier would be 1717986919 and
the excess 6, and 2^32 * 6 is more than 2^34.

The product of two 32-bit numbers has 64 bits and fits into a register. So the
whole division is one multiplication and one shift.

`all.c` compares the result for all 4294967296 inputs, with a counter in place
of a division.

## Answer

3435973837 is 2^35 / 10, rounded up. The shift takes the 2^35 away again.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UO0KwjAMfJUQ%2FziZH13V6dS9gg9gZcyubIWZydrCZPjuVkX9IZj8ueMuJJcejTJGN2QwOfSoC0xYiHVOpctLhQlKDNE0rpUPMtAka1co2BpbaLKTKhUkyHnIo8yCVWSr4Yd2gaBeEPhqlXUtQQdTYLONoNvvXHa6ZlVOxb%2F5jxYMn3A597CDEfA5X6xjvuKxgzQFvgheS%2Fz1sjlfdK3ab0KUJVtGXmou9hUdx%2FsIxj7UTrIYb%2BHbJx%2BfiDhb%2FTEffd8B3DFoTQ%3D%3D)
