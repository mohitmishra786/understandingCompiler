# A product that is not rounded

## Question

Ten pieces cost 0.1 each, and somebody pays `10 * 0.1`. Can something else than zero be left?

## Hint

Newer processors have one instruction for a product and a sum. It rounds only at the end.

## Explanation

`paid` was rounded when it was computed. If `paid - pieces * price` rounds the product in the
same way, the two are equal, and the result is 0. If the product is not rounded, the
difference is the error of the first rounding.

Who may use the joined instruction? Clang uses it inside of one expression. GCC does so
too, but not in C with `-std=c17`. Go may use it, and does so here on Arm64. rustc and Zig
0.17.1 do not, unless the source asks for it. On x86-64 it also needs `-march`, because the first level of
x86-64 does not have the instruction. Arm64 always has it.

## Answer

Yes, about 5.6e-17, and only in some builds.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdk02P2jAQhv%2FK1L0ASiAJkF2loj2sVPXWqtc1AmMcY21iR7az0EX89zpfS7Ki26rJIR7PvHaed%2BwzMswYoaRByeMZiT1KQg9lRPKScIYSRJGHjCo1rYLZBLYFEfstCAPHA7FgVM52av8LOHlmkCrtCgSjzGyn8E0dIS%2FpoSrOWGq%2FwGSG5V6Vu4wBPbg92KiNGo0HXagFZdfI7TjG8owluEczW2pZT4LfCmHSSD5hecHS%2FTFVeSEypq9UiPIwjlxKFbbBRb6x%2BxWXZXgH%2FvcI%2FJxoelid7mM%2FXvjPc3Tx3pfSvwtp5WQ0D%2B%2BH6hsi6JZEl3Wnjwad0KWx%2FWZ8fJRqk7t8xtZYFuUO2MkyZw1GDxhBKluPN9qMGpsSSOOF11jVjZ2N9XAM%2FufqC63NN%2F19x14dhkEQvMEE%2FwEs0ZxZnxZl36FXxvmA8UXwPiI7FUrbHorL%2FxNLD%2BR%2Fz8tLEN6Fb3l%2BsowRw74SY10HW6ZNvNgMmBYDJq76SAWhT24eciIkdq%2FIa0SM0txiVM3MZlwlUgmZCekcT0tJu9vSXZP2ftRMaaaIrZmbQcWN7S3qybWH7bLVT4zGjUKk3S5zD8Lp0oPlGD6sIJgumwJsCyIFHWF01ErythqjcZWs1rQOYfpDC2kz6arUU537o8E8C6N4eGIqD9eX35fseyQ%3D)
