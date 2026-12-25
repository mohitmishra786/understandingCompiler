# An object file, byte by byte

## Question

What is in the file that the compiler writes?

## Hint

The first 64 bytes are a table with fixed places. One of them says where the next table is.

## Explanation

An object file has a header, the contents, and a table that tells where each piece of the
contents begins and how long it is. The pieces are called sections. `sections.c` reads the
header, finds the table, and prints one line for each section. That is most of what
`readelf -S` does.

## Answer

Code, data, names, and lists about them, each in its own section.
