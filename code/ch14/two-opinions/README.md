# Two files with two opinions

## Question

One file defines `float rate`, another one declares `extern int rate`. Who notices?

## Hint

The linker compares names. Does it know types?

## Explanation

Each file is right on its own, so no compiler complains. The linker joins the two
because the names are equal. The program reads the bits of a float as an int.

With `-flto` GCC has both declarations in front of it, and it warns:
`-Wlto-type-mismatch`. A declaration in a header that both files include would have been
an error at once.

## Answer

GCC, but only with link-time optimization.
