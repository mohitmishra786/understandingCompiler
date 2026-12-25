# Three numbers in 16 bits

## Question

A pixel with 16 bits holds red, green and blue side by side. How do you read
the green part, and how do you change it without touching the other two?

## Hint

Green are the bits 5 to 10. Move them to the right end first. What is still in
front of them?

## Explanation

A shift to the right by 5 drops blue and brings green to the right end. Red is
still in front of it. `& 63` keeps the lowest six bits, because 63 is `111111`,
and everything else becomes 0. A number that is used like this, to keep some
bits and clear the others, is called a mask.

To write the field, first clear the old bits. The mask for that has zeros at
the bits 5 to 10 and ones everywhere else: `~(63 << 5)`. Then put the new
value in place with an OR. The value goes through a mask too, or a number above
63 would run into red.

In Zig 0.17.1 a `packed struct` describes the fields, and the compiler writes
the shifts and masks. Compare its listing with that of C.

## Answer

Read: shift, then mask. Write: clear with a mask, then OR.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNU11r2zAU%2FSsXDYpd7DRyiDvcNHQU9rqx1zoER752RR3Z6KMLzbLfPsmK87UR5idZujrn3HOPtkShUrwVimQvW8JLktGINIWoTVEjyQgjEVGtkcz9fOKCNaZEmCldcqFHr%2FNc5OLuFr5AxzfYQFsBTWHFtcpgClUrQWIZQdova4koov3%2BqjE4gtu7XBiheC2w9OeBscA0XWqPGOZimwuwn0RtpNjzzOcW5gbSyUMudk7D4dZPrl%2BX%2F0KK4ED0Xljyv5AP9WEQeJYb%2BB2kEwOzGUzDEH5B0N%2FsiUO%2F6%2FmtSaxdd7xBeTSSsJqmiT1qO%2B0dJvG3BGLr3SOj92QXDXXMGZ5M6OcrxYuhPDmbjzRKn43oRbTLtT1vcJGLzqwANxptdzl5zglUwru8lMr3mIGhaQjxHMwkgb0hwYXJIRTKnV%2FpVVI6Ho8v9J%2Bonpyp%2FuD1qWhmL2j43pM%2BQlewNzskpaVhOujlbfu4WK3TyOu3yzRy2XJ7sHtwEcBN10p9bNGSBD6JPcZJf55v3%2F9A%2B2Rrnwul%2BzturpehG%2FWwQ%2BCObMfEnVNGPmeZYw7dxkD%2FXsj%2FIj9hdSXWD8EKjT6EFwoPAP7VXIvlx5je04tJwQ9ssFD41UJAXLVrruNKFmuMu9a%2BCpRulIvdH34OWbs%3D)
