# Fifteen questions to three compilers

## Question

Which of the optimizations in this book do GCC, Clang and MSVC share?

## Hint

Look for one word in each listing, such as `idiv` or `call`.

## Explanation

Each function of `questions.c` asks one thing. The three compilers translate it for x86-64 with
`-O2` or `/O2`, and `table.py` looks for the answer in the listing.

MSVC follows the calling convention of Windows, so its registers have other roles.

A "no" is not a fault. Some of these optimizations rest on promises that the rules of C make, and
MSVC does not use all of them.

## Answer

The rules of arithmetic are shared. The use of undefined behavior is not.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq1Vttu2zAM%2FRXCwwDn0jROt7bIbT9QrE97SgJDlhVHmCN5ltymy%2Frvo2xZsdMmSAfMfpBEHfKQFEV77ymmFJdCeePF3uOxNw76XkpEUpCEeWOPen1PySKnZnHdhUfB4FfBlEYd0BIIULnNeMpy4AIYoRtYF4Ka7QFoEqVskL1AzkisQG8YEKGeWa4M2CxTjpZEogbQvV4KLjQo9sSE3vhmvutMrHBLUqQohaQPZojMXiEUTwSLIZeaaOa79a61m0oShxFPfIqBanByuiE5dDPHUmxDHJWFGVHXsgmDWaOdClXOalwlbiGfJEfrKSOVy609M0lo%2FCYWM4l5wnWIDH4LrmW4KUScs9g3lmtxkYVatpFchSnJE5sqlz%2B6YfQni3EPk9SIzoWeER6H%2BpnT9naOgn4d4JYRxxPJPJfPLD7QfOKCpkXMYKp0nPJosJkvxXtHCnssB13kAnZwDXcTeD1zxgcwgSlE8A3HMUSl0pnDb3JMp3AHf3Ayn8Poa6n5gdJYiv1SAD7WnmPpZIvhyhgffUHrTXFQioPbI%2FGoFN%2BjNFvcrDBjry4%2F5%2BrOOWCRMIPhpJKsZQ5lungpxGEKAoder1MBzGNUejMgC76atCLBjdqJCwvbueLw%2F8OZk3fnQH8JleGw7rlEv7l2hzqJYIZgW18GF%2FVx%2BtlczbpAjy%2FnQVmgA4FRFqgsUAsXvQZeYKEHw46tvfdu9KWnHJTR4jgcnsgtP5nY45bxUU7xT4zHHal5NXsQwBx2jbycblQtb3foVjdr82bmBL%2F%2FeHjAc7gK8CB2TTcubnAtnjXPETqzQMtX4hrJsvwVtnfAOu6jZtli6KLbYDqfpL7iv5lc265cAtbgu7AaibeMI%2BiWQZZOGTv1whh%2BKd1Gf2rhOmfMd6atiZfKT%2FzI15%2Fxw4%2BAR5PgdoRbMtPVH4J39TiCK%2BzvMxrcea%2F9GkfND8PoJrg%2FA17h%2BxchY7OA)
