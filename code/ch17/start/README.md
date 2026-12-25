# The time before main

## Question

How long does a program need until `main` begins?

## Hint

Somebody has to find the libraries and all names in them.

## Explanation

`starts.c` starts a program 201 times and waits for its end. The program does nothing. A static
one is complete. A shared one needs the loader, which opens the libraries. If all names are
looked up at the start, the time grows with their number.

## Answer

It depends on the number of libraries and of names that are looked up at the start.
