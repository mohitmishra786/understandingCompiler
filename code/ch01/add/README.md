# What is left of a + b

## Question

A function adds two numbers of 32 bits and returns the sum. How many
instructions does the finished program need for it? Do C, C++, Rust, Go and
Zig need different ones?

## Hint

The caller puts the arguments into two registers and expects the sum in a
third one. Which steps are left?

## Explanation

A processor can add two registers. So the smallest program has one addition
and one instruction that goes back to the caller.

On x86-64 `add` overwrites its first operand. The sum has to end in `eax`, and
neither argument is there, so `add` alone would need a copy in front of it.
`lea` computes an address, which is also a sum, and it writes the result into
a register of its own. GCC, Clang, rustc and Zig use it and need no copy.

Go passes the first argument in `eax`, where the result has to be. One `add`
is enough there.

On Arm64 the instruction `add` names three registers, two for the numbers and
one for the sum, so the question does not come up.

Without optimization (`-O0`) every variable gets a place in memory. The
function then stores both arguments, loads them again, and adds.

## Answer

Two instructions: one that adds and one that returns. The language makes no
difference to the work. The registers differ, because Go has its own rules for
calls.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlktGOnCAUhl%2BF0jTRqF11uruN2%2BlNk962aS%2BXyQYUCVkFAtg0O5l37wFnOrqbTjapJh48%2FBw%2BOP8eO%2B6c1Mrh5n6PZYebKscDVWKiguMGtzjHTk%2B2DT9SeUS7LokxRyGwlKg9UQgey%2F1kFaIoQ%2ByOqANRsLbVo5EDt%2Bf6uBXVTQ1T2vh5Y1x8q1HhfLdtq1t8yC%2FoyoVud1LWa%2BIsWzLz354DFcFfCEbHAzy0xvzvIcKO9ab6%2BI%2BDZFldLhA3K0Q7Ob9kfHuv9MMI8wPfEWUmhlbUvYrQ1iW0QXJT54jFmKLic4joyB6hLzDbqirL8hnwAvLDClLoJaKh7SPk0UilIvDK0WjrAbAfPcEhc3UldKO0VINUnKh%2BUm00C9wxC7cceGMIuMQvLzoyH5eEDZJ01vTagqDZzuuSYlOW6R1kPm0RDGGUZbNwlrIXUvZXys5S4mWPhPZBfQIELWQKht5A7iwk3lAl2wQO%2Bf6nsVC7Twh%2B1wE0fAT9xSESnAcjsTyUSNPT2sM8iCF%2BQpHvocagoIh%2BJDi90CwxVPXNulmLVl2vWvUkxdrysTdH28DkC98sTPNawz%2BV1W31zDvoBx84dfwrdR4VvR6lL3pLR14Y8AE4OBDvDn8Ag0dhGg%3D%3D)
