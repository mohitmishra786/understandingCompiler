# One comparison, two meanings

## Question

`a < b` for signed and for unsigned numbers: does the processor compare twice
in different ways?

## Hint

The bits `11111111` are 255 as an unsigned byte and -1 as a signed one.
Compare them with 1 in both readings.

## Explanation

The comparison is the same instruction, `cmp edi, esi`. It subtracts and sets
all flags. The difference is in the instruction behind it. `setl` (less) looks
at the sign of the difference and at the overflow flag. `setb` (below) looks at
the carry flag, which says that an unsigned subtraction had to borrow.

So the type in the source is no property of the bits in the register. It
decides which instruction reads the flags.

Rust has the same two types, `i32` and `u32`, and the same two instructions.

## Answer

One `cmp` for both. Signed: `setl`, `jl`, `jg`. Unsigned: `setb`, `jb`, `ja`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkN1qwzAMhV9FaDctOBBnsEH2c7MH6APUITiOFwyuHPwDhZB3n9OmXTdGmW9kIenjnDNh0CEYRwHr%2FYSmx5oztJKGJAeNNSpkGFzyamkMRbB5vw1mIN1vll4yWEq3FTQJgvy8jskTSHiF7kXQLEjQ9TLRenv5LIDr%2Fy4lK1HuMBqr%2FbdaVAN%2FqvLIjfFsA4tdBUWI%2FZvizzg3MztvVj98%2BRTirbWHPbn2kOdWN4LG1IE%2BRp0FCPwQCJ90a7z1YSNrMI8Vg%2B5Ut1C8Q%2BechVX%2BSfdq%2Fp%2FsSworPa30dJf%2Bdyie87Isf6WyZNHMX1eooZc%3D)
