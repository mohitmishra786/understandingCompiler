# What the names say

## Question

`nm` prints a letter before each name. What does it mean?

## Hint

Which names can another file use? Which ones have no place yet?

## Explanation

`T` is code, `D` data with a value, `B` data that starts as zero, `R` data that nobody
writes. A small letter means that only this file knows the name. `W` is a weak definition,
which gives way to another one. `U` is a name without an address: somebody else has to define
it. The section for zeros has a size but takes no room in the file.

## Answer

The letter names the section, and capital letters are for everybody.
