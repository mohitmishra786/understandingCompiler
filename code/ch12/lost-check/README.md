# The check that is gone

## Question

A hash can be negative, so `slot` changes its sign. Then it tests for the one
number that has no positive partner. Where is this test in the listing?

## Hint

Which value of `hash` makes `-hash` too large for an `int`?

## Explanation

`-INT_MIN` does not fit into an `int`. In C the result of such a negation is not
defined, and the compiler may assume that it never happens. Then `h` is never
negative, and the test is always false. GCC 16.2 and Clang 23.1.8 remove it.

Go defines the result: the number wraps around to itself, so the test is needed
and works. Rust wraps as well in an optimized build and stops the program in a
debug build. Zig 0.17.1 stops in its safe builds, and in the fast ones it assumes
the same as C.

`slot_safe` works with unsigned numbers. They always wrap, in every C compiler.

## Answer

Nowhere. The compiler has proved that it can never be true, under the rules of C.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNlN9vmzAQx%2F%2BVm6dJUIUGyNpM2bpO2tMepk3bYx1FLjEEFc7INlvVNP%2F7%2FANIiJJoPIB9d7a%2F97kzW6K4UqVARRYPW1KuySKZkIph0bKCkwXJyIQo0crMTkrUoCqhAzvYMLUJKW4pgnmcBe6cFT5BDPcQufHCmT52UTkEzh3C9AoyhqA3zG7VNBzv4Wrqw%2BxjN4u7ZZLrVqIxvYPE2nYUKfZiVorl%2FISiFlVZIF8fy4pbiCDovWEncmwYn2s3DwN%2FeuiPN1QyUTdlxeWeHMmK5DY1LtFoj5REP1KIlF7fZcmc7CZ9XGYJp7Pkw4XgZR%2BejgoiW6UPa9K0j5CjL4uVvoByloYQfbZf6FhUXEPd%2BgqZGgw0tl2RdsArxc3Uz%2FbV6sJOl2XnPx5MV5W3DyhWtZFb8SVFK44%2Fa24gUvKVkl7pSqrzYodUwguoZZLEcXyE7wDabATtpSz%2Bg9mBhj9M9rCCnlbYwXKoTjf1iab9InkdbCb71qHInxsh9cDCiDujottiD%2BRS873EyTw5AgK%2FeMWZ4r%2FNFYEoF3Wpo1yymkeNME3N5QGx9yNihRgBY9mTsUPNSnR3r3YZBGasKclr8%2FLDmumNHYc2ajotxALNQVWJnGLeYrbPxf4xXLr2YxOm2txDf1Pt5LD5zM7aoo2cZzd2w3QKWrYcciFBIAds60cu96viYdHoP9IVw6myeQWhP8rs7ERG6TyEN3cwh9dXb5ndOMPNYLDZXn8v8ZtPxfgGuQ3DMgso%2BSsFFi6aknAQYohd%2F5Qm9QpNjHhyvrOVLaokvR33uq3bcvcPUj3NAg%3D%3D)
