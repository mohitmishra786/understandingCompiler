# The benchmark that measured nothing

## Question

We call a function 100,000 times and stop the clock. The result is 0.00 ns for one call. What
have we measured?

## Hint

Who needs the result of the call? And who knows the number that goes in?

## Explanation

If nobody uses the result, the call does nothing that anybody can see, and the compiler removes
it. If the result is used but the input is a constant, the compiler can compute the answer
itself. So a benchmark must hide the input and use the output.

`use` and `hide` are assembly statements without any instruction. Their text is empty, but the
compiler is told that `x` is read, or that it may have changed. Rust has `black_box`, Zig has
`std.mem.doNotOptimizeAway`, and in Go a variable of the package does the same job.

## Answer

An empty loop. Hide the input, use the output, and look at the assembly once.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNrFV9tu4zYQ%2FZWpChTWKnEspU2y8iZtUbRoX7pFkbdVYNASbRORSIGkfEk2%2F97hRbJkJ9t0t0W9D444I86ZOYeH3sdAUaWY4CpIPzwGrAjS%2BCQoCV82ZEmDNMiDk0CJRubm4ewN3K4kpVAKUSvQK6KBlCVsCNegBVSUqEZSDFBQpKKwaHiucfcxvDnL%2BFqwAjhhazpi%2BIIUDS9UOPWBRtHiufUVKwrKDyLmqWBLptUsHzVcsSWnuLcJZRxh%2Fio2UBG%2B80mwIgYuU8Cbak7l9xaP0kSzHPZ79XfK%2BGPGAT8mnGNhDdcQT93aQkgYTYHDDbw1X2cYmoQuZj42P4p8tqS6kdwt4tKTwfj8LLqitoAJMKw6meLXO5%2BDf0dRr5RHnlzGV8lV2G5vmKLIjGEiF1XNSiodX0pUdC6KHXBKCwXbMfyGVXAwAjtVWjY9wroBlYxTaFmyuLZ7rLMZUdVshvES00s6yoIsgBT%2FZYHMgtE2DAddHxL9GU0bFMPGX9H5FhWxgzkFwgVGpdcCdr55rt1OCyhAulfGKxrPgmjfd08A28EYjnX9ZYOwMNtpdON46aB0tTw2vwn3L%2BKpb4e3d4YgX8YXCYZErZ1lBKfvEzhVurjO48vg6aTNy42DJOfx1SeS79r0ZGg4UTSwnDO0HO8mcyIlQ0CAh1kgQ5pWNU6eAiX56sROja6p3IHe1dRxvjCHn2CTS6Y0leOMdy%2B9Q5BKwe0NvCDz288U%2Bd9WuHWSuv1XtOS3znHEmm5r%2Bf%2FYGd3idDmi%2FQlR9%2BQ9y%2Bv6P5F409P4oHhf8Fj7SyV%2FrHgr4ChKJoB67sn4fCBj2Sjd1zF2gSoo0nSFANN0XpL8fjYXW3thLTowVaOBp9CcJyGc3gA7T8CDLqkGEz3kbrNCxI66NtV8PInTAxIh2r%2F55L7sup%2Fk1x%2B4mOG9uSzpXcbrZg6D2SJOT6tUI8dWajCG0GN1hhTAZDx28T6mrumWz%2F1C37c8tlcC8lwjoOfn1rH8CZJlHE8mkwOv6lH77YDapegTW2MLuI53C%2BPWcKtaSI34FpXGM2zYxR9BHQxokH%2BD0ugUIWba8ZIiL%2BbJTPDwJLo8nxlF5sEMR%2FcPYnv7ncHPxgLtDZ8TDoran2OoPr0RJ3j7m6cd%2Fh5aU%2FOLDW9DSUmBV2IBG8m0phw9ck26y9HBRb05hlxMMX5vGnAVlyLlwlmbb9ZfbV4BmBi6FkxzzLR6fODbHu3W1924LIjQd%2FzUTdMMe%2BQ39cXObRZbOHBfXcMFfPzY7vM2NCtxbwX9zSwlbd2acJaj6W6k4Es%2F0iDsRo1kjv%2BQ2EnJMUnc29jLplHGycVQTz01fTdQ0wNb9uVkfdw4BQ7hB6clLIjPWPHAK9xwvOh7irfs4esuPt0v2q7sgT3yj5FVXIgXzqi1%2F2PDeN74rdz3zoD9DK3B3gZ9aBZxp6gePtZimwyx7aViATKLKew7C85nXNFqXIjfhX6PQ6%2FYA%2F1xQ3ajb3g4fU1eZxOHDrRv0DuNaZAfT%2F2fXCoPk%2FgyPrAb%2BJOW%2BN8n%2BgvBiwPFcvf0F0twZ3g%3D)
