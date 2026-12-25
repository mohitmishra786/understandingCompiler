# A box of object files

## Question

A library has a thousand functions, and we need one. What ends up in the program?

## Hint

The linker goes through its arguments from left to right.

## Explanation

An archive, `libshop.a`, is a file with object files in it and an index of their names. The
linker takes a file out of it only if this file defines a name that is still missing. So the
order counts: if the library comes first, nothing is missing yet, and nothing is taken.

## Answer

The object file that defines the function, and what it needs in turn.
