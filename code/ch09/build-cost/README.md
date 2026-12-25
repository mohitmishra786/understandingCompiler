# The price of a table in the build

## Question

How long does the compiler need for a table of 100,000 numbers?

## Hint

It does not run machine code. It reads the program step by step.

## Explanation

A compiler evaluates a constant function with an interpreter. That is many times
slower than the finished program, and it happens in each build. For small tables
nobody notices.

`check.sh` makes sure that the three languages build the same bytes.

## Answer

It depends on the compiler, and the results in `code/ch09/results` show how much.
