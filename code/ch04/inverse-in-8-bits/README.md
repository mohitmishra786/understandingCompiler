# One seventh in 8 bits

## Question

Find a multiplier m and a shift s so that `x * m >> s` equals `x / 7` for all
numbers from 0 to 255.

## Hint

A shift by s divides by 2 to the power of s. What must m be, so that the
result is a seventh? It cannot be exact. Should m be a little too small or a
little too large?

## Explanation

m should be 2^s / 7, which is never a whole number. If m is too small, 7 times
m is less than 2^s, and the result for x = 7 is 0. So we round up. Then every
product is a little too large.

The excess is `7 * m - 2^s`. For x the result is too large by
`x * excess / (7 * 2^s)`. A quotient like 13/7 = 1 + 6/7 is closest to the next
whole number when the remainder is 6. Then there is room for 1/7. So the
result is right as long as `x * excess < 2^s`.

`search.c` tries the shifts one after the other. The result gets better when
the shift grows, because 2^s grows and the excess stays below 7. With a shift
of 11 the excess is 3, and 255 * 3 is less than 2048.

With only 256 inputs one can also try them all, and the test does.

## Answer

m = 293 and s = 11.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9j10KwjAQhK%2ByrC8qVUkFf6r2Ch7AiEiytIG6KfkphdK7GxERX9x9WmZ2%2BGZAT94byx6Ly4BGYyEybO5cxXtFWKDCDL2NTr2OiWHVRE1w9EEbDsu6lCw5sjcVkwZPHXGopzFpu1uAfiZ5kAxpHIXoGHqYQ75fRyhLEOIgefwJ0KYzmvTfgBVs33%2BJTNlHaxpyX3pUldjkSbJteNfCxTmHRQI%2BKbHFMfv41Ktlvha7P%2BZr2idYgl6L)
