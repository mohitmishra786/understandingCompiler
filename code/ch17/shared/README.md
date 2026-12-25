# One copy for all programs

## Question

A shared library is loaded when the program starts. How does a call find its function?

## Hint

The code of the program must stay the same for all. What can change is a table of addresses.

## Explanation

The call goes to a small piece of code, `tax@plt`. This jumps to the address that stands in a
table. In the beginning the table leads into the loader, which looks for the name, writes the
address into the table and jumps there. From the second call on the way is direct.

`slot.sh` looks at the entry of the table before and after the first call.

## Answer

Through a table that the loader fills in, at the start or at the first call.
