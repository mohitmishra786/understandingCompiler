# A promise that is not kept

## Question

`divide(row, row, n)` divides a row by its own first number. Why does it matter
whether the parameters are marked with `restrict`?

## Hint

Calculate the first two rounds by hand.

## Explanation

The first round changes `row[0]` to 1. Without a promise the second round has to read
the divisor again, and then it divides by 1. With `restrict` the compiler reads it
once and divides all numbers by the old value. That is what the author wanted, but
nobody has promised it to them.

Pass the divisor as a value, and there is nothing to promise. Rust refuses the call,
because `row` is borrowed twice.

## Answer

The call breaks the promise, and the result depends on the compiler.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq1Uttq4zAQ%2FZVBC6VObdZ2obuozdN%2BQD8gNkaR5SCQR0aS03RD%2Fn1H6zi3Ql9K50W30Zwz58yeeeW9tugZX%2B2ZbhkvUmYEbkaxUYwzyVLm7ehkPGytbqHVW92q%2B85YEWDhlA9OywDOvqUgqVCA26f1ewoaA2BS4b5CoOisg%2Ft4p2EJ%2BTMtL4C0PDwkU0IMKrnSNfxcwmL9%2FlzhocIKLzg0gxEaT0w%2BEPg23K0wo7rCnfZfB5zxSHVp%2B0Eb5c7OMLkpnkp6skOYLGPZawlZhzYLTqlsq2SwTv9VkPnQLmXxix3S%2Ba%2BMrpaPxe%2BPBU7J9ZxeXg2BG324nINhXEOH8yQQew53%2FRhg1T2WdUpN0Jm2CVyIsCNlYqPzXYzF7ixyPB%2BOWh%2Fro3W9MNTOLcSpsFFktnZk%2BfK%2FiHl9rHSmlhKVmJHMRv5YoW16as6oeoIa0YtOgdoF5RAq9qdiV%2FCN8xODRWRABFJADqOnpxOTM1cSk3NvtFScd872jRNvzSBc8A19nyhhknzmsyuKPM9vfIru1Id%2FZVos9Q%3D%3D)
