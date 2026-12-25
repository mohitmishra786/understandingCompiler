# A product made of sums

## Question

A multiplication takes three cycles, and a `lea` or an addition one. For which
constants is it worth to avoid the multiplication?

## Hint

One `lea` can multiply by 3, 5 or 9. What can two of them do, one after the
other?

## Explanation

In binary, 10 is `1010`, which is 8 + 2. So `x * 10` is `x * 8 + x * 2`, and
each of these parts is a shift. A `lea` does one shift and one addition at
once: `x + x * 4` is `x * 5`, and doubling this gives 10.

45 has four ones in binary, but it is also 5 times 9. Two `lea` are enough.
7 has three ones, and it is 8 minus 1: one shift and one subtraction.

Two cheap instructions that wait for each other take two cycles, and `imul`
takes three. Three of them would save nothing, so for most larger constants
the compilers write `imul`, as for 100 and 1000. 45 lies close to the limit:
Clang 23.1.8, rustc 1.100.1 and Go 1.26.12 use two `lea`, and GCC 16.2 keeps
the `imul`.

If you write the shifts by hand, the compiler recognizes them and may write
something else. Write `x * 7`.

## Answer

When two cheap instructions are enough. Whether three of them pay depends on
the processor.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UtuO2jAQ%2FZWp%2B2JTbrkAbVj60g9ope7bGkUhmKy1yTiyHW1WiH%2BvTYAldBc%2F2PKcM54zc7wnRhgjFRqSPO2J3JIkGJIyw6LJCkESkpMhMarRub9ItGBlJUwaTKm%2FtAz2oIVtNEILAwimSzhwfOctPqQtbljx7ENaPLvhBdPPyk7%2FZ35K7bgcJwN4fBZgskpAZs6Ch%2FCqpbUCYfMGzxluxzCY9FpKN2%2BpB07vc9xzBLdOVXyYUUobNLJAsWUtPDxAxGAEVzG25OhUuOnmqqplKfS7AyQvgnnoIFXbzhoy%2Bh3CyNjtKg8W5DA883LvVBgF3%2B%2BQ12d62DNWN8Zee%2Fv1CVVaObwUa451swHRWuH64eQXJ7DDi1epNrRNQEah6%2BmnP%2BE0gXb8qrO6llikVVPSeMbuNKkD78WN8Cu5UU9uoa7F1ln%2B4uJQZRK9lbKqlbZO6q6ynBzNnRQqQSWxlCg47hrMuwbcX2vBWeTVHw8vntvetzuqPiX5EpR1pJ3SICFZ%2BcR5TEfR9LzY0gHO5UvA37%2BtIP5xXF06t3LnKnT5UUily7poYvDlEj%2B%2B3rKBG%2BA5k9s6Q5lT1%2BD4b60dxRFYh3mx3ebRPx4skXKiXji550BRBuG874Cf%2F%2FrwD%2B7aTVg%3D)
