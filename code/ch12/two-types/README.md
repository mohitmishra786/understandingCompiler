# Two types, one address

## Question

A loop writes floats. Does it have to load the length of the array again in every
round?

## Hint

May a `float *` point to an `int`?

## Explanation

C says that an object may be read and written only through its own type, with a few
exceptions, among them `char`. So a store of a `float` does not change an `int` or
a pointer, and `count` can stay in a register.

The other side of this rule is that you cannot look at the bits of a `float` through
an `int *`. `wrong/two.c` gives a different answer with and without optimization.
Copy the bytes with `memcpy`, or use the function that the language has for this:
`std::bit_cast`, `to_bits`, `math.Float32bits`, `@bitCast`. All of them become a
single `movd` or `movmskps`.

## Answer

No, since the types differ. And to look at bits, copy them.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqFVFFP2zAQ%2FiuHeUloU5J0gBQgQkLiddMeR6rKdZ1g4diR7UBX4L%2FvnLQ06cQWqY3Pvvvuvu%2FOeSOWWyu0siR7fCNiTbJkSiRVVUsrTjLCyJRY3RrmDetMyxygrdbwVijAp5SaOjiztG4kv%2B73hHLA0Mmh%2FYG%2FQr1osYYnKssllTIY4ZzZsFB7MG0g8NECbiG%2BxtcN2CjvsUBMJmHv5x%2Fc75M%2BigWcofvsovT5CoUlM103QnJzoEVYlVymeKQb1%2FMl0fcUolLpyBnOoxfOnDZiyyGybn3LkivyMf1%2FLHIRzEVUCmqFqgbBi314OlZ0MhlqeioUk%2B2aw81KuLxQB5shEmqRe%2F2so04wWGktYcWlfl1uudFBL%2F7mIKDhrjUKMDLLEG%2FJqHU3ndUi1DxdujzYhJDnME96sQrFN45jTEHuC3KcYcma5jMLvO3xByVswmv4UvO%2FZevUmUzSGFDBgUbzkUamtW4oUtOuoBynzaCcpyFEeV%2Fyjv9m5vQSidtgRxJOcDJ2RE8flV7WmEXyRaE85oj6KMHS2K9yjMj%2FY%2BBMksRxfDQ1A8rfRpQrPSJM2TPuQ02F8qWLutHGQYBrV5Cyxr9%2BWVP35Neh9zo%2Fr3SmtFBSKF6oslWsr%2FZXV2x%2FVz2jPZ3C7RrqYWYP%2FXEn3ybM87F6HZqvB6XtQmuhWuuRIbvdQwcd0L1ufltRqSCeQpSEvjYnSjg51BKls4sQ3t8H5cVH9lVnD2I%2B8%2B3yF66hSrCgIK9G483zGQvSJfMFO1Rp9sPg2EuFPvq5O%2Ft6VGWSXo67NejVxahXW1ENm8U3XXPG84M%2BnwM0nJ6d4HfUBu08ncIdyn2PtxQVH47sv75k2zi5So7mCn5yyanlDwiFHyZdCxeVhtY8anAecMo9mcXHH0Ue9NQ%3D)
