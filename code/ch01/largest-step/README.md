# A first real function

## Question

A function finds the largest rise between two neighboring numbers in an array.
How many instructions does one round of its loop need?

## Hint

Each number is used twice: once as the new one and once as the old one. Does
it have to be loaded twice?

## Explanation

The source reads two elements in each round. The new element of one round is
the old element of the next one. A compiler can keep it in a register and load
only one number.

GCC does not do it. On x86-64 one of the loads is part of the `sub`, so keeping
the number would replace it by a copy and save no instruction. On Arm64 `ldp`
loads two neighbors at once.

The listings are made without vector instructions, so that they show one
number at a time. What is left is the loads, one subtraction, one comparison
with the best result so far, and the steps that keep the loop going: move the
address, compare it with the end, jump. Whether the best result is replaced with a jump or with a
conditional move differs between the compilers.

The version in Rust takes pairs with `windows(2)`, and the one in Zig uses
`@max`. Both describe the same work, and the loops do the same work.

## Answer

About seven. Read the listing of GCC line by line, and name for each line the
part of the source that asked for it.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdVFFvmzAQ%2FisnT5oghRSI1E7OUk3qD5i07S2gyCUHtWRsyzZp1ab%2FfTYQhabbHsYDnM%2F33dnfd8crsWgtV9ISun0lfE9onhDBZNuzFgklNUmIVb2pw%2BJ6Ab8eEQQzLVoHhluExqgOlETokNneYIfSgVPgfKDEZ7eExXUpuXdOsJ11qKPal3QQ3ItH5O2jswkIJVuoVS9dXMrXUoJ%2FQsRDKLaBbD26GmUgGmK59%2BZr%2F%2Fk6wrx5dRXDBD3BQz0fOJXZ8grS88LbebWeARqIBsDdUDY%2B74RnOkkImDBv48eg640c9v2Gd3raatVpLtCcqSV1m98UfktpN3JO0u8FpI1UqTOI6QFrpwx%2FQUit22%2Fq%2FJa8JSdsHWQpVvmXPyeYYcOyl0YJkQqltJ1lq075incym966udKNfC%2FXxBeFz1u%2BKqoY0jvwxolqgSPN9szz8onLvXqyUREvO6ajo2bcHCG8t3mQYLCyKp6IHODLRol9lCUhN6Ude44HMkv5aSvVrvPnFViVUvcP0EvLGgTfYeiJL8l9SeDi1DtjI01hMfXaqkjGNqHQW8%2FTh0vML%2BwJo9QKXiOlocV3hj3tNDPOp5zSxPE%2FlDZ5nmXZhVKQ3sNcqZM69yDEoUt9fbs5CTeU2OQzxVbvFHvh7VwwfNbKuA8M%2BKhAwXZR%2FZWEGQMHZoYWpoPzYuLy5XK8Nhz5cT5j01B883JFwU5Aj0Omp%2FGK%2F2tWXrL8Nr8k8AcK%2F5vBnx0Twve56rhLG8M6TLXys44m8FW9%2FQZJDZA1)
