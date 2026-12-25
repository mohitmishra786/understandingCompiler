# The price of a call

## Question

`clip` has three instructions and a `ret`. How many instructions does a loop need for one
element when it calls `clip`, and how many when the body of `clip` stands in the
loop?

## Hint

Count what happens around the body: the argument, the call, the return, and the
registers that must keep their value during the call.

## Explanation

`call` and `ret` are two instructions. The argument has to be in `edi`, and the
result is in `eax`. In `total_far` the compiler cannot see what `clip` does, so it
assumes that every register which a function may change has changed. The address,
the length, the counter and the sum therefore live in registers that `clip` must
give back unchanged, and `total_far` has to save those registers for its own
caller first.

In `total_near` nothing of this is left. The compiler also sees now that the
constant 100 is the same in each round.

## Answer

Eleven instructions with the call, of which four are the body, and eight with the
body in place: the gain in instructions is small. The time says more, see section
7.2.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq9UkFugzAQ%2FMrKJwigBCq1ESntE%2FqAgCLkGGrJ3UW26aFR%2Fl4bh4ZDD%2BVSH2w83pmdZffCjDBGEhpWHi9MnlmZp0y12I9tL1jJOEuZoVFzf5FogSs5RP5jILeb%2BADbDUiEFsm%2BCw2dVAI22xprVIQ9WLKtOnWtjrjLYsFTN4GbwhSBcY2XGsGtOwMq2B0C2JGGaHqRE%2BqOZ0B3JEkcIvwKrKQKBkOCo2zim4gWdtQYohx09f6Mba3kMFd1QuFcLkr7sXUjBxheIN%2Ft4HXayxs4Sy5KntT%2BseaQ8A%2BFu45y%2Bhhcn%2FS964z3%2BWPhnmiwYRxY9lZA1iFlVguRfQpuScsvAZmx54rnT%2ByazlzuJ6Z4yPe%2FCyy4%2FjqiJqUyRTSYhVoz6xXrJnB1m1b9gIW95voNo64G%2FQ%3D%3D)
