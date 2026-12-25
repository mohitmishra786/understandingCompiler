# Memory below the stack pointer

## Question

A function that calls nobody needs a small array. Does it have to move the
stack pointer?

## Hint

Who else could write below the stack pointer while the function runs?

## Explanation

On Linux the calling convention promises that nobody touches the 128 bytes
below `rsp`, not even a signal handler. This range is called the red zone. A
function that makes no calls can use it without moving `rsp`. `pick_digit`
does so: its array is at `[rsp-24]`.

`volatile` forces the array into memory. Without it the compiler would put the
constants into the file and no stack would be needed.

`leaf` has a local variable and touches no memory at all. A variable is a name
in the source, and a register is enough for it.

Windows has no red zone. Code for the kernel of Linux is compiled with
`-mno-red-zone`, because an interrupt does write there.

## Answer

No, up to 128 bytes on Linux. Most small functions do not need memory in the
first place.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UEFqwzAQ%2FMqyh%2BK08sFJaMElb%2BgDYhNkSVVElJWR5ARi%2FPfIcmjaS7Ww2mFGM6xGDCoE4yhgvR%2FRSKwrhpaTHrhWWKNAhsENXszAOtJgFf8u8sQZ5LtbNTQ2BOlk3HsnBxFhBxxeoftcKK%2Fi4OmHfIOCp9atEj011JChCL0Rp4M02sRihtejEcen%2BcVZHo1VMHNZFfbbNsWMGwYVg23q09%2B0hyobwQts2iUtLSXcuU9e%2Frk4Cl29rxPl%2Brj8CJZfayhDlDtRfeDE%2FtedyZVeyfLmSP161aa6A2uicmQ%3D)
