# A comparison that becomes a jump

## Question

The processor has no `if`. How does `if (kilograms > 20)` decide whether a
function is called?

## Hint

The comparison and the decision are two instructions. What must the first one
leave behind for the second one?

## Explanation

`cmp edi, 20` subtracts 20 from `edi`, throws the difference away, and keeps
four facts about it in the flags: was it zero, was it negative, did a signed
result fit, did an unsigned one fit. A conditional jump reads the flags. `jg`
jumps when the first number was greater, for signed numbers.

`is_heavy` returns the answer in place of acting on it. Then no jump is
needed. `setg` writes 1 or 0 into a byte according to the flags.

GCC puts the call at the end of `parcel_price`. The jump leads there, and a
light parcel runs straight on to `ret`. Clang writes the call where the source
has it, and a light parcel jumps over it. The condition is turned around: `jg`
in one listing and `jl` in the other.

## Answer

`cmp` sets the flags, and the next instruction reads them: `jg` or `jle` to
choose a path, `setg` to make a number of the answer.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UNFqwzAM%2FBWhp6QksLiwjYztF%2FYBSwnGcTJR1zZWUiih%2F16bkIZROvlJd6c7fDOyZiZnGeufGanDuirQSDtMctBYo8IC2U1BpeXsqAPJx7Z3of3VxmcJyT8a21iyI3gZdab1gZTOEnAk44YgT5w3dm4sxKEesjsMXyBe8oVI88c7%2BSYw6HEKdvOCHYhIXddU4qiX58uzxIf7FLoYxM8pd%2FJkdNgKQDVUryJSzo9LM1h%2BCyh57D5V9YbXYtWpVJTYV%2B%2F%2FiA%2Fx3QCWqnX3)
