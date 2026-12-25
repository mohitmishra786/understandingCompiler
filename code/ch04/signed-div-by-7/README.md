# A quotient below zero

## Question

In C, `-13 / 7` is -1. A multiplication and a shift give -2. What has to be
added, and when?

## Hint

Mark -13/7 on a line of numbers. In which direction does a shift to the right
round, and in which direction does C?

## Explanation

-13/7 lies between -2 and -1. A shift that keeps the sign rounds down, to -2.
C rounds towards zero, to -1. For a negative number that is not a multiple of
7, the right result is one more than the shift gives.

For a multiple of 7, rounding down would be right already. But the multiplier
is a little too large. For a negative x the product is then a little too
small, and even -14 lands just below -2, at -3 after rounding down. So for all
negative numbers the correction is the same: add 1.

The compiler takes the sign from the number itself. A shift by 31 with the
sign gives -1 for a negative number and 0 for the others, and subtracting
this adds the 1.

Signed numbers need one bit less, because the largest x is 2^31. So the shift
34 is enough, where the unsigned version needs 35. The multiplier has 32 bits.

## Answer

Add 1 to the quotient if x is negative.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UNFqwzAM%2FBWhvcRb2jVulpS0zS%2FsA%2BYRUtskhkwusbNlhP777JUx1odJICTujuO0oNPOGUsOq5cFjcIqS3FoqZvaTmOFElN0dhplPO4MyWFSGg7OK0N%2B3deCBIUNnH7X5Psk7jMTtAiCUKP200gwwyOUe0GXG3pz%2Bmz6ltStLJ7KfhAcIUIsibPIG89muAeeP%2BW8KDe8hLqGbc72f8y%2BhQ%2BQzHCADbu6hhTSvp3NoMffpCi7rOABsmd%2FfQGunjmsQrijzEq8pD88GT%2FCt9nuH%2FJr6C9W92k7)
