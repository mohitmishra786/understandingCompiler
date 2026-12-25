# Where does the time go?

## Question

A shop reads orders, looks up articles, writes lines and computes a checksum. Which of the four
should we make faster?

## Hint

Guess first. Then let `perf record` interrupt the program 1,000 times each second.

## Explanation

Each interrupt writes down where the program is. A function that runs for half of the time gets
about half of the samples. Go has the same method in its library: `runtime/pprof` writes the
samples, and `go tool pprof -top` prints them.

## Answer

The search for the article, which goes through the list from the start each time.
