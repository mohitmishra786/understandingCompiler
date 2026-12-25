# Tables for the debugger

## Question

Does `-g` make a program slower?

## Hint

Compare the instructions of two builds, not their files.

## Explanation

`-g` writes tables: which address belongs to which line, and where each variable is. They
stand in sections of their own, and nobody reads them while the program runs. `check.sh`
compares the bytes of the code. They are the same.

What a debugger can show depends on the level. With `-O2` a variable may not exist at some
place, and then no table helps. `-Og` keeps them.

## Answer

No. It makes the file larger.
