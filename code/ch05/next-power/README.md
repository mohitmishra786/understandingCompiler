# The next power of two

## Question

A table grows by doubling. For 100 entries it needs 128 places. How do you
find 128 without a loop?

## Hint

If you had `111 1111`, you would only have to add 1. How does 100, which is
`110 0100`, become that?

## Explanation

Fill all places below the highest one with ones. `x | x >> 1` makes sure that
the place next to the highest one is a one. Now the two highest places are ones,
so a shift by 2 fills four, the next one eight, then sixteen, and then all 32.
Each step doubles the filled part, so five steps are enough.

Adding 1 to such a number gives the next power of two. If x is a power of two
already, the result would be twice as large as wanted. That is why the function
subtracts 1 at the start.

The other way is to ask the processor for the place of the highest one. The
instruction is `bsr`, and `__builtin_clz` in GCC and Clang or `bits.Len32` in
Go lead to it. Then one shift is enough.

## Answer

Copy the highest one into every place below it and add 1, or shift a 1 to the
place behind the highest one.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9k29vmzAQxr%2FKzXuD83c2VVZRyL7ApFXa3pUOUccQq2AjMCpalu%2B%2BsyFZonRDinM8Pv9s33McSCe7ThndkejpQNSORGxBqlyXfV5KEhFBFqQzfSvcy0elRdXvJMSd3SltV%2FttqlO9nsGPvYRCtZ2FxrzJFkwB9s2A3ecWVAc4VjLH2WEBhWlhgKI1NTCwBvjPkK1gtk51j8iQZxa0HGzmQcFZG2iqD6kGfIbl8mGK4HeCw3YL7EbhN8rdjXJ%2Fy9lMUitt32oU5559dBd954CZML22cvfuQc%2BMOMG7fsFfBOdEyiCOIQg5LCHLXnpVWaUzUf0KBlQYpeOuWH9h6kZVsv3rEREl23CcMo0dzSPLbwhCWxLBPpPj4pQnnJc8ZPf%2FSX4%2BpfMr60tz6X2Ti1fUoc6VdrVQdWNaCwHGNiVFjcMY1rndr1%2BU7ZxAfX%2BsSxNpo3SltEx10WvhK%2FjoHR5grAid%2FuHgOFPpfI0cbPVV6pAHw5LRyQyPcacJ6Lhk7LwomTiBy0zt2G6X6oMzBFgc8zsM5%2FNxdWpV4VpgauBJO1FnCfBROZ6TL65A4UNyszDXSgRYmNX3psW9MYteIPxwRcEThcyTfHQijZyUWPzEqrwt5ekjSwk9g9w2j26XSmOqefVz%2F%2ByesmJ88%2BmqI1wXPB%2F%2FABFuTu8%3D)
