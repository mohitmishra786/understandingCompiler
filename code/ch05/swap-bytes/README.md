# Four bytes from a file

## Question

Many file formats store the highest byte first. x86-64 loads the lowest byte
first. How do you read such a number, and what does it cost?

## Hint

Four loads of one byte, three shifts, three ORs. Does the machine need them all?

## Explanation

The source describes a number: `p[0]` goes to the top, `p[3]` to the bottom. The
compiler follows each byte from its address to its place in the result. The
four addresses follow one another, so one load of 32 bits reads them all. Only
their order is reversed, and `bswap` reverses it.

If the file stores the lowest byte first, the order is already right, and the
load alone remains.

Written as a loop, the same function is two instructions with Clang 23.1.8 and
a loop with GCC 16.2 at `-O2`. A compiler knows a pattern only in the forms that
somebody has taught it.

So this way of writing is portable, does not depend on the order of the
machine, does not need an aligned address, and costs one or two instructions.
A cast of `p` to a pointer to a 32-bit number has none of these properties.

## Answer

With shifts. The compiler turns them into one load and one `bswap`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVku1uwiAYhW%2FlDfvjR%2F2AGme0LtkV7AJsYyrFSkQgQDMX9d731s6pyeYy%2BgN6OKd5KOdAvPBeGu3JdHEgsiBTGhGV67LKS0GmhJOIeFM5Xr88Sc1VVQhIfCikDv3NS6pTPejAK%2BhqtxIOpIYc1lIJMA5XWoR347Zgc74VIYKNLDfCB1h9BIE250MfOoNUV%2Fi1mC0DKJMXy5UsWxyZAtT6BOWObaf6kGrA4USonIbWJdO2i2EGSQJsBMc7mZ5lOoZjk%2FwatxZ2tkwwaBdxNkv1qT7RPY6SISjxP6L4ZyL2NxG9IRr%2BQoQ%2FaKmMsQ%2BYvgN7mMNw1ohrvJQWboA8izglMMKp221feerA%2Fsogs9ndKfcNEvaCm53Fm3bX7hBe0jHDLWNDUyrSe2PQw7rMOX0mp%2Bji43XHWEwnD8wZPp9pttAk)
