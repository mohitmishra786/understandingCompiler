# Where the arguments are

## Question

Two points of two `double` each and a weight: five numbers. Which of them are
in registers when the function starts? And what about seven numbers of type
`long`?

## Hint

Linux passes up to eight floating-point numbers and up to six whole numbers in
registers.

## Explanation

A struct of two `double` has 16 bytes. The calling convention of Linux splits
it into two halves of 8 bytes and treats each half like an argument of its
own. The two points fill `xmm0` to `xmm3`, and the weight is in `xmm4`.

Whole numbers use `rdi`, `rsi`, `rdx`, `rcx`, `r8` and `r9`. The seventh one
does not fit. The caller stores it in memory, and the function finds it at
`[rsp+8]`, above the return address.

A struct with more than 16 bytes, such as `struct reading`, always goes into
memory. The caller makes a copy of the whole struct for every call.

Arm64 has eight registers of each kind, so `seventh` needs no memory there.

## Answer

All five `double` values are in registers. The seventh `long` is in memory on
x86-64 Linux and in `x6` on Arm64.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UuFqwyAQfpXDX2lnC8lgGy19hj7AMorRqxVSLWq6hNB335m5lmywhOPzvLvv%2B1BHFjAE42xgm%2FeRGcU2JWetsLoTGtmGScZZcJ2XKQnRdzLCxRkbYawt0Kdc17QIPYdhW9sbRW3z3icafYqoDsqEKKzEYkYgOMzyhsNscFHbuYbqYQfNuocViHW%2FndeGqTZMtSHXPMbO20wHSyiIYZlonlI%2FrYZF8pwst85qCHhFG0%2FFlJC9CZuMMqPKiBmPGfXDb9YVpKPJUNHQQiZRCqQ43mXzAXgUyhBHns9mbHCeQzRnkrqKtsP7AU8N09bBHYtfJP6PEb%2B%2Bj9eWLlS688W06B%2BXzqQuXyoquUv8fg1sta9gFaLayfKV3fhPn0yPo3ou3%2F5p%2FqD%2FC0%2FDxG0%3D)
