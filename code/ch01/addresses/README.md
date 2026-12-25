# Where an element is

## Question

`p[0]`, `p[2]`, `p[i]` and `s->level`: how many instructions does it take to
compute the address?

## Hint

An `int` has four bytes. Write down the address of `p[2]` and of `p[i]` as a
sum.

## Explanation

The address of `p[i]` is `p + 4 * i`. An x86-64 instruction can compute a
start register, plus another register times 1, 2, 4 or 8, plus a constant,
all inside of its brackets. So each read is one instruction.

The fields of a struct have fixed distances from its start. In `struct sample`
they are 0, 8, 16 and 18. The `long` needs an address that is a multiple of 8,
so four bytes behind `count` stay unused.

`lea` does the same computation and keeps the address without going to memory.
`place` uses it as a calculator: `start + 8 * row + 16` is one `lea`. In
`place_any` the factor is an argument. The brackets only take 1, 2, 4 and 8
written into the instruction, so the function needs a real multiplication.

## Answer

None. The address is part of the instruction that reads or writes, as long as
the factor is 1, 2, 4 or 8.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqFUlFuwjAMvYqVr8KKtHYSQyB2hR2AIhQlWYkWkip2mTbE3ZeErh0rGs2P8%2Bz3%2FOL6xFAhameRLTcnpiVbFjkz3NYtrxVbMsFyhq71Il60JfCKy92b9kiZCDSCCE6bSWVPlYXweUWtt9BsHreryp4rW9meR3vt5T1eOeZx%2B3nFysE4W4O%2BwdY9G8m3ggD5oTEKurrIF661tLrckw454qYDcO88gVFH1SO6tkqC2HMP79rKqL%2BKDY5OS0BFu0uL7LrhFPOh22AUZy8JgfWVjwAnF2M4WQlwlpxN%2FmSjoZQcTPYlaQrpgY3hQmUpROKeuvl59zGaYMrDQ8zBFBYhKuZjrfRHbul1EeovdUc6lvxSD3sm3KHRRvlhF5moi3kZUq6hy5Ky2WsJMyS5FsUzO%2Bc%2FdSLubPlULP4p3obzDTqz%2FM4%3D)
