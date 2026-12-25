# A value that has to survive a call

## Question

`total` needs `price` after it has called `tax`. The called function may use
the registers for its own work. Where is `price` in the meantime?

## Hint

Some registers belong to the caller: a function that changes them has to
restore them. How does a function restore a register?

## Explanation

The convention divides the registers into two groups. `rbx`, `rbp` and `r12` to
`r15` have the same value after a call as before it. All others may be lost.
GCC keeps the value it needs in `rbx`. But `total` is itself a called function,
and its own caller expects its `rbx` back. So `total` saves the old `rbx` on
the stack first and restores it at the end.

`twice_the_sensor` passes the address of a variable. A register has no address,
so the variable needs a place in memory. The function takes it from the stack.

Before a call `rsp` has to be a multiple of 16. The return address takes 8
bytes, so a function that calls another one moves `rsp` by 8 more, even if it
needs less. That is why you see `sub rsp, 24` for a variable of 4 bytes.

## Answer

In `rbx`, whose old value waits on the stack. A variable whose address is
needed lies in the stack frame.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UMtqwzAQ%2FBWxh5KkzsEufWDTb%2BgH1CUIeXEF6spoV0nA5N8rWbhuL5Uu2p3ZmdXMwMhsPTG07zPYAdq6AqdpjHpEaMFABexjMLlwnkYl%2BrpbHlOwBvddTz0VwIt2v6Ge5p5UOgElBipddVCP6n5R%2BRG4ZY2zt0Ni6uHESOzDzpKoQ0COTopLbsglzZzkE1dWHtucMuWsXcRudd707hZg3%2F3ZaemlnZqyRvqt8V%2BTdRi2RMCM9VOTID9JiQqOb406sgyvpn6GW7XyTE6ueahf%2FiF%2FpPsNQTF9KQ%3D%3D)
