# A promise of your own

## Question

`x / 2` needs three instructions more than a shift if `x` may be negative. How do
you say that it is not?

## Hint

What does the compiler do with a line that can never be reached?

## Explanation

`__builtin_unreachable` in C, `[[assume]]` in C++23, `assert_unchecked` in Rust and
`unreachable` in Zig all say the same: this never happens. The correction for
negative numbers is gone.

If the promise is broken, the result is wrong without a message. `show.c` does it
with -7. GCC and Clang give different wrong answers. In a safe build of Zig the
same line stops the program.

## Answer

With an assumption. Nobody checks it.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9k9GOmzAQRX9l5H0JSmiAVN2KdFeV%2BgGV2r7FiHWcgVgFG9lmRRPl32t2Q2OnSvwChmvPvcfjIzFojFDSkHxzJGJH8nRBGibrntVIcsLJghjVaz5OhLSwZ001G1%2BGiMojleCGRttrCQMsIVtTeaKSyklbGnHA6wWigtkAXyCJ3ufjKMttLxorZNlLjYzv2bbBWbS%2BVcIZ46rtRIP6Yp7wOv2UuV%2Bqs%2B%2BpSPw9g9jY3RNPH8lpMen4GDJbpZ%2FviItJnoVM5nOfirHMCg53A282zJi%2BRZf6%2BcnFLor1bXQ4WHTfKPlGSbhtybvuvDUcp7WXokO0hptk%2FgfzlnM%2Bz1bgYntpV0Fa3Rvrx10ul%2FAAP1mF9g%2BV4%2BxleIHWqUAqC1sEibUj8oofqOz6LfTSODFUgdMcxCqLIH4en3Cm5Azl%2Bd7ly3OHC7V1rcD3yH%2FjbgJ3xvbG64zrYSNV2TrDDRZBxYCjX77U5oYDn%2BWdLtNpmiTJVed4BD8GBA%2Bi9gHi0CltQ0NO8s%2BRZ%2BdyT8C7FGHrfN2J11%2FagZoNC8iie5fjkKSP6ZVr%2BIENMoPjgUJcqVbYuNKsxbhT7iRQj7GK01%2B8WVSp)
