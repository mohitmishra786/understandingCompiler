# Where did my function go?

## Question

`fare` calls `discount`, and the listing contains no such call. Did the
compiler remove it, and how can you be sure?

## Hint

A missing call can mean two things: the body was copied, or the work was
deleted. Which tool names the difference?

## Explanation

`discount` is small and visible, so each compiler copies its body into `fare`.
This is called inlining. All of them can report it: Clang with
`-Rpass=inline`, GCC with `-fopt-info-inline`, rustc with `-C remark=inline`,
and Go with `-gcflags=-m`.

`log_fare` is only declared. The compiler has no body that it could copy, and
rustc says so in a remark about the call that is left. That call is the last
thing in `fare`, so a jump does the job.

In Go the body of `logFare` is visible. The line `//go:noinline` keeps the
call.

## Answer

The body was copied into the caller. The remark names both functions and the
line of the call.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdk02PmzAQhv%2BK617CEhog1TYiH5dKvbbqHtdRRB1DrQUb2aaqms1%2FrwcDCyEbdcsB5Pl4PfPMcMKaac2l0Dh5PGF%2BxEk0x0Uq8jrNGU4wxXOsZa0oHLRJDaeIC4OOXFNZCzODA2XCaI%2BIExHIPoqZWglnRUH7XaDVmogzEURASiHzQ5YqNshfd77e%2FkcKNtXtU%2FsaojhEPlqF6K5N8dxVtnYqy4oXTL30hymF%2FuJltLJ%2BWRnXPQ6%2Bxij4XqVab7kouGDtKSi51uzYG7U5bmn0CZ%2F357lTjMfEfH%2FIjP02zBZN8GeC0a3ODSurIjUMbcDx8NOG7P4XdZPd4Z5UALcfaFW9hfFmtXsj5jy6j6eAM3sOuMhkMOLp%2B3E4ILocEVW1Nq8ibevOBjU3FBLEl7GHgh18OxQ2qqc5jeq0JovbZr9%2FFPJQ2roKtieiqn%2BgUSVWvCGr9KzBc1W7FjrNGDr90xaj8w2%2BKorCMLwgPGD4ccQwl0OCVUqfrB2VKRfNX1dWUhnbR1YagsHyK1VQYs6OsDLLuKFXC3rBzzk994Eeibm2kosO4WKRy0RIN%2FtW0V7zpR%2FbFcG2jK2TurzihnCDt0H5epnd5ZMp3LUz6DYHBAHXzHP5mVRuTCjZOt1Z6K1b0wbBbNqT77sMm1MXBYSP73A%2BnqFcGvC%2BlG31wPbO2mxmAK%2FFCj0%2Fd5OxDvC36sRUqeB0Zmf44aFStianMocgaARCoBn3grBvEFWIGcHyiWDv1t9cRPH9xbaVsG378183iBk%2B)
