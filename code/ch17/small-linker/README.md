# A linker in 130 lines

## Question

Can we join two object files and run them without `ld`?

## Hint

Three steps: give each piece a place, find the address of each name, fill the gaps.

## Explanation

`link.c` loads the files, copies their code one after the other into memory, looks up each name
in the symbol tables, and fills the gaps. Then it makes the memory executable and calls
`price`. It works on x86-64 and on Arm64, because only the way to fill a gap is different.

A real linker does the same with more kinds of sections and gaps, and it writes the result
into a file.

## Answer

Yes. Joining files is copying, looking up and adding.
