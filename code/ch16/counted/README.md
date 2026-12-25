# Count instead of measuring

## Question

Two versions of a sum take nearly the same time. Do they do the same work?

## Hint

Instructions can be counted, and the count hardly changes from run to run.

## Explanation

`count.sh` asks the processor for the number of instructions. If the machine hides its
counters, it uses Cachegrind, which runs the program in a simulation and counts there. The
output names the source, since the two do not count exactly the same.

## Answer

The new version needs 11% more instructions. Its time is lower on some machines and higher on
others. A count is exact, but it is not a time.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkt9OwjAUxl%2FlS69gG7DN%2BI%2BJxvgA3ngHxMyuQJOtXdpOY5a9u%2B06EIxR2ovmnH6nX88vpyWaac2l0GS%2BbAkvyDyJSJmLbZNvGZkTSiKiZaOoC7RRDTWQqmAKLbgwqDmjTEeoFacswlbllc7QZSvhbt94WY6ofd3gpDaQUV8txkfCV8E%2B%2FhWvxCzAy455Q8gN8rL0Qj3FI3Ysf%2F%2BEFAxUaqORY8PYFMHs3A%2BtRLsSsMuFuqmwQJz5zEYqjFya90l73EHYIwzHXuCWKwkXkEu%2Bnno4CIao%2F3GIUR%2F1pHCPNI5jPODyNsYc8XiwUsw0SrjHbKIb2n6SjTU3tvlDl5Z8LgpUTWl4XbqUtci9iInitPH%2FAf%2FWfDS4ncUB7dkksm%2BlN9hrj8kMou4nFYvRFwWOnGdkJ5XKqualHYXDNBO6Ta5SeyVr48ecTJ5TTLQpFjS5Jl2011E39elFcvOHeG33F7OLALo%3D)
