# When is a call the last thing?

## Question

Three functions end with a call of `price`. Which of the calls become jumps?

## Hint

Look for anything that has to happen after the call, or that has to exist during
the call.

## Explanation

`next_price` has nothing left to do. Its call is a jump.

`price_and_tax` adds 5 to the result. The addition comes after the call.

In `corrected` nothing seems to be left. But `correct` received the address of
`amount`, which is a place in the frame of `corrected`. It could have stored this
address somewhere, and `price` could use it. C allows that until `corrected`
returns, so the frame must stay.

In Rust, a value that is freed at the end of its scope is work after the call that
the source does not show. Freeing it earlier makes the call the last thing again.

## Answer

Only the first one, and in Rust the one that drops its box before the call.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVUltuwjAQvMrKlSqgIEiqPhQKH%2B0BeoAGRa6zUEthHdlOQULcvZsQl5Q%2BRPPj2Ls7M57xTjh0ThtyInnZCZ2LJBqKQtKqkisUiVBiKJyprKo3mjyUVivs1X%2Fa47o%2Fhc9vPAD%2Fhg7BbwxIi6AJJBk%2Bs7DUBcJgnNK70TkoYy0q36AM5NpU5PvTlFKqDwi3PjthSWmXUs1h0VeWggguwRVE9ew%2BjDelTFKeebk9B6HPEDddhFYd5s10K%2B9zPmi%2FPOr%2BBnssMSgbqMy6ZAPs0WShVtFtzCVT%2BoP7YvQcw8j5fKaiO7Efhj5VhxFfR%2Fd%2FNC9Ce%2FwlO1s5342PjUXWmIqnVEB7nWXXigT0ddyH0bxegyUXL2SyNaMWuEiprF6hIieXCF%2FgGOfVbDHPumiPZvvASPMAGUgPPYM2mP%2BxVHQ%2BT4H8HgrJ73AGDVsbVm5Nech%2B2hXUtP4u6FQJ4SZjLSfOBS1BA%2B%2BThFt7x9v%2B%2FCJsFE0mk5OU62wX%2Bw93izK6)
