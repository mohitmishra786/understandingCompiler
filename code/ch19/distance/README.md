# How far is another core?

## Question

How long does it take until one core sees what another one has written?

## Hint

Let two threads write one number in turns. Each one waits for the other.

## Explanation

Each turn moves a cache line from one core to the other. The time depends on the way between them.
Two threads on the same core share its caches. Two cores on the same chip have to go through the
cache that they share, or to ask each other. On a machine with several chips the way is longer
again.

`taskset` and `numactl` choose the cores and the memory of a program from the outside.

## Answer

From some nanoseconds to some hundred, depending on where the two cores are.
