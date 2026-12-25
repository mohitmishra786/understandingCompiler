# A rule and its condition

## Question

May a compiler replace `x * 2 / 2` by `x`?

## Hint

With 8 bits you can try all 256 numbers.

## Explanation

`every.c` tries them. If the product keeps only its lowest 8 bits, half of all numbers come back
wrong. In LLVM IR the word `nsw` promises that the product stays in the range. `opt` uses the
rule in the function that has the word, and leaves the other one as it is.

## Answer

Only if something promises that the product does not leave its range, as signed numbers in C do.
