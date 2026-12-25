# The sample stands one line too low

## Question

One instruction of a loop is slow. Which one does the profile name?

## Hint

The interrupt comes while the slow instruction is running. Where can the program stop?

## Explanation

A processor finishes what it has begun before it handles an interrupt. So the address that it
writes down is not the one of the slow instruction but the one behind it, where the program
will go on. `lines.sh` counts the samples for each instruction.

## Answer

Often the instruction behind the slow one. Look also at the lines above.
