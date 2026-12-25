# An optimizer in 200 lines

## Question

What do names with one value make possible?

## Hint

If each value has its own name, a use can point to the line that made it.

## Explanation

`tiny` reads a program without jumps. It gives each assignment a number, and then each pass is a
short loop: `fold` computes what is known, `same` finds values that were computed before, and
`dead` keeps only what an output needs. You choose the order of the passes.

The check writes 300 random programs and compares their output before and after the passes.

## Answer

Passes that only ask "which line made this value?", and need no other analysis.
