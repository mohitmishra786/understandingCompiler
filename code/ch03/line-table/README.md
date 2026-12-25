# Which line made this instruction?

## Question

In an optimized function the instructions no longer follow the order of the
source. How does a debugger still know the line?

## Hint

`scale * 10L` is inside of the loop in the source. Is it inside in the
listing?

## Explanation

With `-g` the compiler writes a table into the object file: from this address
on, the code belongs to that line. `objdump -d -l` prints the lines between
the instructions, and `objdump --dwarf=decodedline` prints the table.

The product does not change during the loop, so the compiler computes it once,
in front. The table still assigns it to its line inside of the loop. If you
step through the program, the debugger jumps into the loop, back out, and into
it again. This is correct, and it is a good way to see which work was moved.

An option for optimization is not changed by `-g`. The instructions are the
same with and without it.

## Answer

The compiler writes the table. It names the line that asked for the work, and
not the place where the instruction ended up.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNptUEtqwzAQvcowqySWIHKhLU58g0IPkIRiZNkI7JHRp4ua3L1j2U02lRaPeT%2BYmTGYEKyjgNVlRttipQQODfWp6Q1WqFFgcMnrZRgc9RB0M5j2K6RxpzkXwVKEwyQgqyTynE37K81XAn5rMI1Qw%2FG0Up3zsMu8zSzDGYihKPawxR5R13XBRPblXjiAOn6cnp6luahhutgbFJt5k%2B8reBOTp8XIPHO8lXbjZAfjn5uj7tVryZKb4noSlJ8lyB5kR05Gb4z8Njo6b38MyBDbWqs3vIu%2FuF4OV76o9387Hv4b%2F1%2Fb1HNK)
