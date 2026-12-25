# One function in five languages

## Question

Count the zeros in an array, in the usual style of C, C++, Rust, Go and Zig.
In which language does the loop have the fewest instructions?

## Hint

The work of one round is: load, compare with zero, add 0 or 1, move on, test
for the end.

## Explanation

The five sources look different. C has an index, C++ a call to `std::count`,
Rust an iterator with a filter and a count, Go a `range`, and Zig a loop over
a slice.

The loops do the same steps. None of the languages adds a check for the
bounds, because a loop over the whole array cannot leave it.

GCC, Clang, rustc and Zig count without a jump and without a `0` or `1` in a
register. They compare the number with 1. For unsigned numbers only 0 is
below 1, so the carry flag is 1 exactly for a zero, and `adc rax, 0` adds the
flag. Go makes the 0 or 1 in a register first and then adds it, which takes
three more instructions. That is a decision of a compiler and not of a
language.

The listings are made without vector instructions, so that one round handles
one number.

## Answer

None by its rules. Four compilers write five instructions for each round, or
six with a second jump, and Go writes eight. What you write in these languages
describes the same loop.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVld1ymzgUx1%2FlrDLNoAAu2Nt2hti56QPszuauxsMoRLCagMQIke7E8bv3CMkO2G12ykWwjs7X%2F3cksic973uhZE%2By7Z6IR5KlEWmYrAdWc5KRkkSkV4Mu7aJRsoZSDdIUL1yrPigx0ICQBm66CMZtSXO5zyXgM65HR9hAcuuMldIQjDtitOJrDRJfYUidh31EBUG3FTvYoM%2FEbp8xYxj6fJqbQUtnRNMhl9hxqdpONFy%2FqSJlnX5e4pbqjJNL4r%2BWEFdSxUZzHj%2Fz0igtXjjEvXnclOkXctgdIhe9nDMJwymVKyHLZnjksGZNjSnMv%2B1dLt%2BsfcckGnJExYwo4YIi1ssy67U%2B8byDZ9YMvH%2BD6XWOvmNw4DwWD7wWMqCRj1hw%2BWhXCXU0csn%2FMxwjc%2FI1JxfFi7Lr%2FmeMvvK04z26OTVFyXqzdgoQXmHuAkkP9L1J%2FOYgwnCZTEaxmo1CD72ZzqKa9%2BmQZHC9FavljkJ8B4NtE7w0j0wgoIAuKtHYH6%2FX18%2Bv8OyO3sKxpp7l1VaqosX6Dd%2FlshseYJA9qzjMIM%2B7KHQfdBnceMqrZQQyc31cdnR5LhpR8iyrtGoLzb4XHdMG82EOSt%2BBrNM0SZIzzBB%2FBcR8Ihw3SnX9BO6fM7gvov4Z228ztNvdSRc9h6vdtfRizz8C%2FoTDK9Lez6%2B%2Bh%2B8%2FHuEGUh94%2BNWlt8e8U9qcs0cNFv72ZvdT%2FLOGpwfdiey2yWIhd%2B8e55ck%2FZKeg%2F6HN5z1%2FL5lTYNnW7XCxJVmLY87hfeM6wn0TzPotZoy71j5hHZomZBWpGhHkTmpWpMTa%2Fn4sVaZxKSNkDyX1SDLyzHhlLCqnZC95Cg3Nw5thpjtyg6kwE%2BINWhshvur4Xxzg0NxMzkafIIwdEs7AfdnOho%2FmbEnqyCgLtxWk2PtW3yvYZXYH2F4TO5qR%2FCdYbfo1rInHngJ9uBHrmmXSPyq52Oe8d8IjMGBgA%2Bwosd9VCU%2BrM505caWPQrzqk4vDKnV2NQFZHo7bv2xcX2fEuKHXZQBDmxx32lsI5CRdXTyKD0HaB3%2Ftn6NDHKinnLy3j2vm3T5eX7P7dHaHX4AhPigrA%3D%3D)
