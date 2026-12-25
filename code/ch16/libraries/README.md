# Let a library do it

## Question

What does a library for benchmarks do for us, and what is still our job?

## Hint

Look for the number of rounds. Who has chosen it?

## Explanation

Google Benchmark and Go's package `testing` repeat the function until the run is long enough,
and divide. Both can keep the compiler from removing the work: `DoNotOptimize` in C++, and
`b.Loop` in Go. Nobody but us can choose an input that is like the real one.

## Answer

It chooses the number of rounds and prints the time for one. What to measure stays our choice.
