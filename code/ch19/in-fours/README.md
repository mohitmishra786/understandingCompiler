# Four products at once

## Question

The sum of products of small numbers is most of the work of a neural network. The
numbers have 8 bits and the sum has 32. How many instructions does a processor need
for it, if the compiler may use the newest ones?

## Hint

Count the steps in which small numbers are made wider.

## Explanation

Without the new instructions the bytes have to be widened to 16 bits, multiplied,
widened again and added. `vpdpbusd` on x86-64 and `usdot` on Arm64 take four pairs
of bytes for each sum of 32 bits, multiply them and add all four products to the
sum. Nothing has to be widened, because the wide result is part of the instruction.

GCC finds this by itself in a plain loop, if it may use the instruction. Clang 23.1.8
takes `vpdpwssd` on x86-64, which needs numbers of 16 bits, so it still widens.

## Answer

One, for 32 products on x86-64 with AVX-VNNI and for 16 on Arm64 with `usdot`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdkN1qwzAMhV9F6KptbGha2Ea2PEMfoCkjc9zU4EjBP21G6LvPbjbGbidfHPxJ52B5Rq%2B9N0weq%2BOMpsOqFGhb6mPba6xQoUDP0al8MRSg4%2FD%2B8Rm0X6nkChDJm550B%2BrSOthMAhb%2Bh94EWKYeaN3Q3BCkylk%2BDlDD9nUhZ3aweoyZB03yBpSkKNbLRK7sKWqYjuYEG7gl%2BbY7HaKj3E%2Fg3lB6uOJhNFa73%2BVQ9eXTLrV4DMvWKA97kEN7na5EBuSZWEZybK20zKMH6UNXq%2FIZ7%2BInQ%2BUP2u3Ll38GndL5AiIReKM%3D)
