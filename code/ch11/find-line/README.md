# The end of the line

## Question

How do you search 16 letters at once and still find the first match?

## Hint

A comparison gives 16 answers. One number can hold them.

## Explanation

`_mm_cmpeq_epi8` compares 16 letters with a line feed. `_mm_movemask_epi8` takes the
highest bit of each byte and makes one number with 16 bits. If it is 0, there is no
match, and the loop goes on. Otherwise the position of its lowest one is the
position of the first match.

No compiler here does this for the plain loop, because it could read behind the end
of the array. Our function demands that n is a multiple of 16. The Rust version
handles the rest one letter at a time.

It needs an x86-64 processor. SSE2 is part of all of them.

## Answer

Turn 16 answers into 16 bits, and count the zeros below the first one.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9VMty4jAQ%2FJVZp4rYvILZFEuZkMvWnveQI1AqIQZQxZa8eoS8%2BPeVZDuYvHxxIk23Z6a7eYk0as2l0FG2eIn4JsrSfpRTsbN0h1EWsagfaWkV8%2F9ccMFyu0G4waLgwiguhvvbpViKXIod5FwgQbGJmeMzwPZUQdfgo%2BlDuBcJXHVBANdAobC54WWOILeQTqB7tRQvSwHuqdCEFOl4yuFAhcENzIEUBdFoUoIln8aXy6W4TGYVYisVxOET3BWOZu51A8K%2FenNHnkDN7J%2BGt%2BTIsKbNJd1Yorm7iOPzz3eT2E8APeBJ87k2jaZFw8KKEv9V3QXyft17G%2BaWBmtudA0p5AMWVN9XKM%2BVzPyOpEBfFgZDyvawfjIYdvRGtIXYEyWnI%2F8oNFYJP7jrcG2527EgzDzHsRWa74TrJqDqlo7Vq0YJd3r8oCYpc8rF15q%2B6dYSoDo47LnTNw5iQKcDHrbgK%2Fgxh0q%2B1ji93uysF1714tzHZFE6HnVyaMR26WTsrmRpKutGg79jGGizmbP0V3TsN3XMO3n8M51%2BU7xqysdnxldWm7b3rUZwmCyjiu2z7HE6IZPrLOvO%2FMJKu4atOAXAT5pBZ2GnqwQGt2A1f8bGhTkaqByi%2B25cbRK3M48YUk3Y3op7nWU36eQ2PvM3dSsPqMS5qPpLD7lBFSdDFLZARQ3GZ16%2FuoK7uz9jH7iSKuOjhg%2BonsB1P5hcQ6mkI9FSnSC%2BudqgzjF0i22%2BpuCLTK6DqkA18Gnb9A3sq8iFcz98afwwjGoTJ%2B8JPsbl28y1vHWcncUmTOcsOHo%2FWe08aqDrf5F6oXJoFOVO1x15RiW1268bL8jZYj2epcmPuvEJnjcq5Sgc0LPWoHDdC%2BI3EpZSc2%2FQ%2BLXDXoHBfA7VPpOhFQdFSyJVHACBLamjerEQkhTOtjmuKh%2FWsjk%2FoZtmGf1eRm1vEqVre3arSNtpH0RWzfSJWRtLB%2B%2FrnDPMsq2SBVH0QLyrKjrHUff0eWRVmo5Go3cx9OFbHf8Dg4YEtw%3D%3D)
