# Two results at once

## Question

A division gives a quotient and a remainder. A function returns one value. Can
it return both without memory?

## Hint

`idiv` leaves the quotient in `rax` and the remainder in `rdx`. Which
registers does a function use for its result?

## Explanation

A struct of two `long` has 16 bytes, and the calling convention returns it in
`rax` and `rdx`. `idiv` puts its two results into exactly these registers. So
the function copies the first argument to `rax`, extends its sign into `rdx`
with `cqo`, divides, and returns.

Rust follows the same rules in an `extern "C"` function. It adds two tests,
because Rust stops the program when the divisor is 0 or when the quotient does
not fit. It also looks at the size of the numbers: when both fit into 32 bits,
a shorter division gives the same result. Clang does the same for C. Go
returns two values without a struct, in `rax` and `rbx`, and it
tests the divisor as well.

`count_up` returns 24 bytes. They do not fit into two registers. The caller
reserves the memory and passes its address in `rdi`, in front of the real
arguments.

## Answer

Yes. Two registers carry up to 16 bytes. A larger result goes through memory
that the caller provides.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqFVG1vmzAQ%2Fiueq0mwkAWyLpPo6Jf%2BgE7qxziKmGOIVTgj20iTUv77bGwnQLUOiZc77rl77p6DC1ZMKS5A4Xx%2FwfyE8yzBTQl1X9YM55jiBCvRS2oNpWVPNVLnUjJ0IYDM0QioESvpOUGSKf1AYDAngVnseD2KXkdjuD5zqFXisB0TXcNiAj7hHIgKdHHhaONDE49Hn73DFrRIyXQvASnLYUJBnyWb0624VDpBilEBpzGdPC2JOxQVPehj3znelRTtO6IuUFui9n0yRqEVyq5P2wVB7QiayVLRdrxh8jZ9TOtstzWvRKedLHj9vEVrpU8FzX7g4TAkLnI700n2Sk%2BluttL1snoKT4Q6PrfgezLVDqrWo747j4J9JQO9jjAuz2IY2uKNMynYX80Mx0Q%2FEQwquAm7FGqyMniMnhpRiNG68d5ZW94Bu%2F0dUQWKqPhg6nJLEvTdDG2ybC%2BzYZVi%2BmoupK%2BGj9qSw62a952QmrTY9Vqgq1ns6lFDoJDw4ERqHqgrvNns9FhmT1LDtp2HN0%2BieAyvRMdVuA%2FK%2B0FGCtZXpGHV0KG0LxwiaP19zSNH4L7Z4GMHczVyuEc0lO8IjMD8z4Du0%2BDdUMRPenD4P7RdRyieTVq%2BsXnGWGfisDt7c0leixC2eAx5dfeda1MdFcCp5GR4etLJw3lRdVk8t%2BJrxQG9zDexovF%2F7LwBiKCxSvB8QebVDfZdjffJLtHh%2BEvIxTAPg%3D%3D)
