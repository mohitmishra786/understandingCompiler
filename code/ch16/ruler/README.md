# A ruler for the frequency

## Question

The number of cycles of a chain is always the same. What does it tell if the chain takes longer?

## Hint

Cycles have a length, too.

## Explanation

Each step of the chain waits for the one before. No cache and no jump takes part. So the time
of a step is a fixed number of cycles, and it changes only if the cycles become longer, or if
another program uses the same core. The program runs one, two and four copies at once, and
each measures the step at the start and after 3 seconds.

## Answer

The clock of the processor is slower, or somebody shares the core.
