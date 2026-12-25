# A shift is not a division

## Question

`x >> 4` and `x / 16` agree for all positive numbers. What do they return for
-1?

## Hint

-1 has only ones in its bits. What is left after shifting out four of them, if
the sign comes in from the left?

## Explanation

A shift to the right with the sign rounds down: -1/16 becomes -1. The division
of C rounds towards zero, so it returns 0.

To use the shift for a division, add 15 to a negative number first. -16 + 15
is -1, and the shift gives -1, which is right. -15 + 15 is 0, and the shift
gives 0. For numbers that are not negative nothing may be added. The listing
computes `x + 15`, tests the sign, and selects one of the two with a
conditional move.

Unsigned numbers have no such problem, and their listing is a single shift.
Neither has a division that rounds down by definition. In Rust this is
`div_euclid` for a positive divisor.

## Answer

-1 and 0. A signed division by 16 needs a correction for negative numbers. If
the number cannot be negative, use an unsigned type.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVkN1qhDAQhV8lTG8UtDVu2RZLvekD9AE2ItskugF3Ivkpgvjujd21uy1U2NyEyTmZme%2BMYKW1SqOFYjeCElDQBLo9tn7fSiiAQwJWe8PnQqEjVg1OSnSHaK6GmOHIkIRjpPMGyUAeCN2%2BMJwYMvz%2BcVCNk%2BJff1mSx8Xv0aoWpbiMqZen6EdbHxoW5vrYq06aCxTwlm7zIOnenWghfc9Jap145fQJpmTx8Rk%2B39DnFXO12PNfWRlv3XVcdzvU9THonawY9v6DyAAV1mXwxoA0eEVpbDQURG3ymKTlfJMz4QntHM8tHZtOa7PS916oz1p63ikR0W28kp2hNMuyP3nMKVTTF7YNu9A%3D)
