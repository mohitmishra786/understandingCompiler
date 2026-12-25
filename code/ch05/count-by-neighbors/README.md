# Counting by adding neighbors

## Question

How do you count the ones in a number without looking at each bit?

## Hint

Read each single bit as a number of its own, 0 or 1. Add the neighbors. How many
bits does each sum need, and how many do you have?

## Explanation

A single bit is already a count: the number of ones in it. Take pairs of bits.
Their sum is 0, 1 or 2, and that fits into the two bits of the pair. So
`(x & 0x55) + (x >> 1 & 0x55)` replaces each pair by its count. 0x55 is
`01010101` and selects every second bit. A single addition works on all pairs at
once, because no sum runs into its neighbor.

Then pairs become groups of four, with the mask 0x33, and groups of four become
bytes. `steps.c` prints each step for the number `1011 0111`.

The version for 32 bits has the same steps with longer masks and three savings:

- `x - (x >> 1 & 0x55555555)` gives the same count for each pair. For `11` it is
  3 - 1 = 2, for `10` it is 2 - 1 = 1.
- For groups of four the mask can wait until after the addition, because a sum
  of at most 8 fits into four bits.
- The product with 0x01010101 adds all four bytes in the highest one, and the
  shift brings it down.

## Answer

Add all pairs of neighbors at once, then pairs of pairs. For 32 bits five
additions are enough.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9kdFqhDAQRX9lSKFoq2WNbiu262Nf%2BwG1iMTUBuwoxkBA9t%2BbGF1xoTvzlDv36FxmIpJLKTqUJPuciKhJFgWkrbBRVcNJRhgJiOzUwOzjTiBrVc3hTY61wPHpJy%2BwQIVSNMhrYJ3CseyQyzL1lDGk5QjaL3AqEExdjH0lBgkn8DTcw0Efj8qHR%2FvKc4gu0usV9W32mCmHW1scz6ATDExXdWEHPqoBwXOonR3eZ8IJhkis9fxPjDlETPcptFlBQ3i1rqv1v3oLFy%2B1JaR7fY%2BspsT3l31d7wNpeLCzyPX80cTlMPdi3W8vWj5sNyWsiZ6pGXX96I5Nwg8KoTnjiUUv5BysPmZvT%2BMovWH%2BMv0HmTijyw%3D%3D)
