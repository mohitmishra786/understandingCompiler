# Rows and columns

## Question

Where is `grid[row][column]`? How many times does the program go to memory to
read it?

## Hint

An array with 8 rows of 10 numbers lies in memory as 80 numbers in a row.

## Explanation

In a true two-dimensional array one row follows the other. The address is
`grid + 4 * (row * 10 + column)`. Ten is known, so the product is made with
`lea`. In `cell_flat` the width is an argument, and a real multiplication is
needed. Both read memory once.

`cell_rows` gets an array of addresses. The first load fetches the address of
the row, and the second one the number. The second load has to wait for the
first one.

Go has both kinds. `*[8][10]int32` is one block with known sizes, and Go
checks both indexes against them. `[][]int32` is a slice of slices: a load for
the row, a load for its length, a check, and the load of the number.

## Answer

Once for a true two-dimensional array, twice for an array of rows.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlU8FunEAM%2FRV3DhUQ0ixUSiOq%2FYZW7ZEZVWgWyGjBg4ahOWz4944x2y5Kt2oULrD2s5%2Ffs%2FckxnocjcVRFOVJmIMoslR0FbZT1daiEFqkYrST0%2FTDoAddd11EH60zh%2FJBldlOpdBZbMHZp%2FVL227qMZZ4kgjhcbWfHHJJQKmSAeqzxFmixHPjH01X%2BUiHcTxQLKGKteeTOfjH1zJBwnVwA9coA2pcBCXMm1Dgf3kI%2BxdFwTRt%2B8F0tftjrNBtdp%2BHlB08Oy5uv%2BRwO%2FrDXmefxKzmlJH5ZgWtvdzBUOljiENfGVx09IN1HqRoei8FRe7uWlugNdgZrCU2E2reGpkCybqzoPhjnrJCnp0cj2GJQ1Ap%2FbWtrQ5e4%2FlGhpIxUKryFTwvvFx5lsYkN4oZ%2F7Nyy1BwKWVpRKTFPoCPdXRB%2FhBTtrEOHKVd8LbmDks%2FTultqnTqnJV%2BDZRawZ4nj7LdLnF0VjGDZn6xCIKdawpFmfmNE5iGd%2Fie%2FxEumBnDu80wNyHy%2FLxdwXXk787SDxUaHYX7%2BfB9cAEWLTXxGTBfCGQZAfmVgB1GUtijFPE%2Frr7tsvx%2Btzl7OnU1%2FwIt9o1Z)
