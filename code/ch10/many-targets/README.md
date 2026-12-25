# Eight orders for a robot

## Question

A `switch` with eight cases becomes a single jump through a table. Is that
better than seven comparisons?

## Hint

How many addresses can the jump go to?

## Explanation

The jump reads its target from memory. Until it has arrived, the processor does
not know which instruction comes next, so it guesses the target.

If the orders are grouped or repeat, it remembers. If they are random, seven of
eight guesses are wrong. `bench.c` measures all three cases.

## Answer

It is one guess in place of several, and for random orders it is nearly always
wrong.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdk1FP2zAUhf%2FKkSWklrpAygZTQh4mLYgHIFJaxAPlIXNNiAhOZCeiKOp%2F37XdUm0DKpFEuU7ud05u7OueGWlMWSvDwruelQsWBpxVuSq6vJAsZIJxZupOC%2FsgVfeMWi%2BkRo%2FrNJtdcEzTGxuSn9MZx21i7%2Bc0TjJKXaa3Nl6kVwnH7Ca75kizX0k2xSqaK9PqTrRoqlxI8qtqVWDJ8cphWtlE%2FzMvefU0EFRri06ZslByAfGYa%2By7mri3UEPSfVE5V%2F1cgY6%2F1A1i9EccdAW2KAs81BoDpyopexRROIOiMBoNPeFsXspWPGLgvnJX3g%2FRb5MiN9LPYojm4BWjmIL%2F9d9a5k%2FRP6ibaY%2BOd6B2NSy53GlqV8yTuzz9qoZrCBsa%2BzjGHk6%2BfVS1a4I32WGM7x%2BQtk18KbH7STet75K2lcK3lnH4MlorxySN1vrlRo%2FV1mE91LLttEJD3vSGulzUz01ZSb3dCUwUwcmEUnXT%2Bi3CxukEY9MuYhGcshXfcMLumMlx8OMT%2BJ7OP%2BmXBYo%3D)
