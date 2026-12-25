# Three pointers that may meet

## Question

The mean of two pictures is written to a third one. Why does the compiler hesitate?

## Hint

What if the result is stored one byte behind the first picture?

## Explanation

If `out` lies one byte above `a`, a round writes what the next round reads. Then the
order of the rounds counts, as in the example `in-order`. C allows such a call.

GCC at `-O3` and Clang at `-O2` compare the addresses before the loop. If the arrays
are far enough apart, the vector loop runs, and otherwise the plain one. With
`restrict` the check is not needed. In Rust a `&mut` slice never overlaps another
one, so there is no check for that either.

The loop body is a small surprise. `(a + b + 1) / 2` needs 9 bits for the sum, but
`pavgb` computes it for 16 bytes at once.

## Answer

It has to check that the arrays do not overlap, or be told so.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNrFUttu4jAQ%2FZWRK1U2BJZQqRuZdl%2F2A%2FYDCIqcYKilZBz50qVF%2FPvaSYCUVn3dech4JjP2nDPnSKy0Vmm0hK%2BPRG0JTxNSC9x7sZeEk4okxGpvqhjcKaxqv5XwZN1WoZu%2F%2FMoxx1etttCoA%2FUhlxUOJtq7BKpwq4NLTnzKlAnUGveALMdjjhBspw3QLqngGRar4J4Ag5tOWV8RLVy%2FVptQcH6RUSpiZgpl71IGP2DJVjmexhMWohXGXec00jqjKgdfD3x9cbD%2FBCDsoNJNq2pprnsiVRX3tHxIs%2FBft67fIpn9WcJsh3rm0ei6ntVatxZmYWPPVfqTnJJz%2Bz59XN50PozqNufK5QdBGG%2FdWBOtL2GH3foDKg73jXew9tkmARGi%2FlQOJwZjmqhO4P7AwueNgcLIylw5aYpwBWXzd9VS0bvy0hhtoiNz1KePnO%2BMbuiBBcau4Ru7EgjCgs9WffNpkMPdGnXRBEy13OQYEXi0YidBHsLzCDn5nZMBVWFsD2wSgfmsgzUZhJB10EYRcvBWvcvLvN5KCJRybmtVSc6PccLCiL9FVKJN4GMcoZ%2BGaSOln%2F%2FSTqrIbjup%2BDJbxuy3MjJpulgsboQQ1785%2FQMAHEhc)
