# The same function in V8

## Question

JavaScript has no types in its source. What does a compiler translate then?

## Hint

Print the bytecode of `full` with `--print-bytecode --print-bytecode-filter=full`, and look at the
numbers in brackets behind the division.

## Explanation

The bytecode says only "divide". Next to the division there is a place where V8 notes which kinds
of values came by. The compilers Maglev and Turbofan read these notes. If only small whole numbers
came by, they write code for small whole numbers, and a check in front of it.

`--trace-opt` prints a line for each translation.

## Answer

It translates for the types that it has seen so far.
