# The whole product

## Question

Two numbers of 32 bits can have a product of 64 bits. Where does the upper
half go in `int64_t p = a * b`?

## Hint

The type of a product depends on the types of its two factors. The type of
the variable on the left comes later.

## Explanation

9 times 9 is 81: two digits times one digit each can fill two digits. In the
same way the product of two 32-bit numbers can fill 64 bits.

`(int64_t)a * b` extends the factors first and multiplies then. The listing
has two sign extensions and a multiplication of 64 bits, and the result
returns in `rax`. `too_late` multiplies 32-bit numbers. The upper half is lost
before the result is extended.

For factors of 64 bits, the product has 128. `mul` puts the lower half into
`rax` and the upper half into `rdx`. The function returns only the upper half,
so the listing ends with a move from `rdx`. This upper half is the tool with
which a compiler divides.

## Answer

It is cut off, because the product was made with 32 bits. Extend one factor
before the multiplication.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkEFOwzAQRa8yGjYOSpHsVqEKkCtwAIIs1zGOpTCuYlssot4dt2lSNiDszf8z4%2BfRnzCYEJyngPXbhK7Dmpc4KLJJWYM1aiwx%2BDTqs7lzpIfUGXgOsXMUH%2FqmpZayqnYywpfrDMtmK7JRJSzyULQ0tQT5jCamkYBdnxQK7uHw1NLpJyd6LwcV%2F8tK194FdnMrNi3c3tle9mr4YGspk1f9C%2FqyJ2OJgrNkOpAyF7nYz7tD00C1K%2Ba%2Fclbafx7dYMZbnqgtr0Ru%2BWOcg8bNq4BNjvBF80c8lcucPucutnz%2Fx%2FB7vt%2FFbYyd)
