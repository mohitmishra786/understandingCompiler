# A long loop body for short arrays

## Question

Clang unrolls this loop at `-O2`. When does that make the function slower?

## Hint

What happens before the first round of the unrolled loop, and how often is an
array long enough for it?

## Explanation

The unrolled version first computes how many rounds of the long body and how
many single elements there are. For an array of three numbers the long body
never runs, and the computation was for nothing. The function also needs more
bytes, and these have to be loaded before they can be executed.

`bench.c` calls the function with 0 to 7 numbers in a random order, and with
4096 numbers.

## Answer

When most of the arrays are short.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlUFtOw0AMvIplfhKSIJJIgEKTK3CAbkHRZhtW2trRPqRKUe%2FOpguFf%2BwP2zNjS%2BMVnXJOMzns9ivqCbu6RDPSHMZZYYcSS3QcrNyGO03ShEnBzvlJk3%2F4HAQJCrFtmw8PLpwyGW95uEH35xIM0wyUC1oFQYwb6dmPBnp4fE3EkS1kV7W%2BorHsgGIpijwptkhbRQ%2FnvT7AO2QJGAZo8%2B9DVvlgKSkjdBEUbUg%2BLdoo%2B2sV5Vw%2FNZHixacfYPXWQBXd9bJ%2Bxkv5o5PbS5q2fvmn%2BEhcBbJsTGWYF%2Fdn%2FRDzC5L7e5g%3D)
