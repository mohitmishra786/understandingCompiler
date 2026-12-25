# Four at a time, for any number

## Question

`raise-eight` knew that there are eight prices. What if the number is only known
when the program runs?

## Hint

Divide 14 by 4.

## Explanation

The vector loop handles four numbers in each round, as often as there are four
left. What remains is done one at a time. In front of both stands a check: if
there are fewer than four numbers, the vector loop is left out.

GCC 16.2 does this at `-O3`. At `-O2` it wants the preparation to
pay off in the first round, and here it does not. Clang 23.1.8 does it at `-O2`.

`bench.c` measures short and long arrays. With wider registers there are more
numbers left over.

## Answer

A check, a body with vectors, and a tail for the rest.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNTtsKwjAM%2FZWQJ3UtuAkq032DH%2BB8mF0thS4Z7abI8N%2FtvKD45MlDSM45yRkw6BAsU8B8P6CtMU8FuopMXxmNOSoUGLj3ahzObGu4VL7RfmKpg1mtjdc6CHBMBkjAuD1epyUNJUHEiT1MHqSFAuab2LZAsSXJ9KkY8TqztwdIiujflHQrKX5W3LTWaf9Jh0qN6bJFuo48t90zO8pdBvJELHvy7Jx0zG0AGbq6UOkKb%2BJtN%2Bky%2B3Eu%2FtRlX7pDrDuu%2FmGi)
