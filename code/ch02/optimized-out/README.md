# A variable that is not there

## Question

You stop an optimized program at the first instruction of a function and ask
for its variables. The debugger answers `<optimized out>`. One step later it
knows all three values, although it skipped the lines that compute them. Where
does it get them from?

## Hint

A variable is a name in the source. Which things does the processor have?

## Explanation

With `-g` the compiler writes debug information into the file. It has a table
of lines, which says which instruction belongs to which line of the source,
and for each variable a list of places: in this register from this
instruction to that one, or as a sum of two registers, or nowhere.

With `-Og` the compiler avoids changes that get in the way of a debugger. The
lines run in the order of the source.

With `-O2` the instructions of three lines are mixed, so `next` jumps over
lines. A variable may have no register of its own. If the compiler wrote down
how to compute it from other registers, the debugger can still show it.
Debuggers differ in how much of this they use, and LLDB shows less than GDB
for the same file here.

When no variable helps, ask for registers. The calling convention says where
the arguments are at the first instruction, and `finish` shows the result.

## Answer

From the debug information, which describes a variable as a computation from
registers. The registers are always there. The variables may not be.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9kFFLwzAQx79KuCK0rtO16ITqBN%2Fcg%2Foi%2BGCkZE3aHWSXkqQilH1303bSPZm8JPf75bj8e3DKOTTkoPjsASUUWQpaUNOJRkEBFaTgTGer4RIhVbqTij04L9Fc7R85cSpL4b3FXedVWcYxGSSNpJKEIXm2Q63j4bAPXVw61qzwKuHUc2JhjZZwim0mh12Owv1M1Y%2B3IuDRumbZ6ox544X%2BY4uTumD57cmxyneWJi2UjsPEEdZS1exj%2B%2F5cvjxtXzkNnQ4CKf42KOfRWhtAHXO4kDw8hHT6zjplN6skmdpFiiTWnEJQlTm0qJWdw4SqydZ5QKb1U8qwfMvZMuS3qbI7OKb%2FeM2Z9xX2LzlIiZ8%3D)
