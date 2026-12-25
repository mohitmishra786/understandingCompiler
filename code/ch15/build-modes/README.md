# The modes of Rust, Go and Zig

## Question

Rust, Go and Zig have no list of a hundred flags. What do their few modes change?

## Hint

Some modes differ in speed, and some in what the program checks.

## Explanation

The program counts the primes below a number. `rustc` without flags checks for overflow and
optimizes nothing, and `-O` does the opposite. Zig 0.17.1 has four modes, and one of them,
`safe`, optimizes and checks. Go has only one mode. `-gcflags='-N -l'` switches its
optimizations off for a debugger.

## Answer

Two things at once: how much is optimized, and which mistakes stop the program.
