# Choose with a mask

## Question

How do you choose between two numbers with arithmetic only?

## Hint

What is `x & 0`, and what is `x` with all bits set on the other side of the `&`?

## Explanation

`-yes` is 0 for 0, and for 1 it has all 32 bits set. `a & mask` is then `a` or 0,
and `b & ~mask` is 0 or `b`. One of the two is always 0, so `|` puts the result
together.

GCC and Clang do not turn this into a conditional move here. The formula also
works where no such instruction exists, for example for several numbers in one
register.

## Answer

Turn the condition into all bits or none, and combine with `&` and `|`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlkcFOwzAQRH9lZQRKq5jWqURRQjlyReJKqspxN4lFYke2I0FL%2BXbs0IbCgQs%2B2DvaWa3meU8sWiu1siR93hO5JSmLScNV1fMKSUoEiYnVvRFBXEglmn6LcGfdVip3Xd%2FnKle9LxfJxoGotbYYjfoNbQyj4md1MYHZNPRTmIM2wGA6y9U%2BV%2BDP6Gq5fYEVUO%2FLgl9pKKSzYYA3DegSXI3tMBrmDLreKIg4XA2jE3iHqPDiY1BZrg658nmEbjvZoPnOTETFbhLf0p37gkHoYwLUx1wJtiSH%2BOQTgU2yYLd%2FmNcne%2FID5U5W5zDxtdPGQamO2Da%2BHw1E%2BkUSAz%2B%2BxfBOwgVHPsIvHeHMgV4GkNm%2FGezmbMl%2BxYInbJBbfOB%2BIy11Kx0tDW%2BRdtr%2FEpqQdn34BGs8tjs%3D)
