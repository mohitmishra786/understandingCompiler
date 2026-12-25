# Three multiplications, two speeds

## Question

`((a * b) * c) * d` and `(a * b) * (c * d)` have three multiplications each.
A multiplication takes 3 cycles. When is the result of each function ready?

## Hint

Draw an arrow from each multiplication to the ones that need its result.

## Explanation

In the first function each product waits for the one before it: 3 + 3 + 3 = 9
cycles. In the second one `a * b` and `c * d` need nothing from each other. The
processor can start the second one while the first is still being computed.
Both are ready after about 4 cycles, and the last product takes 3 more.

The number of instructions is almost the same. What differs is the longest way
through the arrows.

A compiler may change one form into the other, because the lower 32 bits of
the product are the same in any order. Clang 23 does so and writes the same
code for both functions. GCC 16 keeps the order of the source.

## Answer

After 9 and after about 7 cycles, on a processor that can start one
multiplication per cycle.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVUFEKwjAMvUrJ1ybzYxNUJp7BA1gpXVZnYUtHm%2BHH2N1tGeqfYALvkeTxSDJDMCFYRwHq6wy2hbosoNfUTbozUANCAcFNHlNhiYUjo%2FSdjVeaHD%2BMz1JXFyJRsxKu1OaSZkkihjc8eRJZpsVGNHkETNCeJC2SJCU5P53SrLRiO5i%2FXD%2BmGSbTfHWNm6MbRtsb%2F70OsCv3VRy5kdezYXupxDZwe8byAEvx1mH6QrUrjz%2FEt5gvMJdkoA%3D%3D)
