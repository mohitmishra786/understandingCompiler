# Sums of floats before the program runs

## Question

May a compiler add 0.1 and 0.2 for us? The result is rounded, after all.

## Hint

Who else would round in exactly the same way?

## Explanation

The rules for rounding are fixed by a standard, IEEE 754. The compiler follows
the same rules as the processor, so its sum has the same 64 bits. With
`-frounding-math` you say that the program may change how it rounds, and then
the addition has to wait.

`x - x` looks like 0. But infinity minus infinity is "not a number", so the
subtraction has to stay.

## Answer

Yes, as long as nobody changes the way of rounding while the program runs.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UG1qwzAMvYrQ%2FqRbEhoP1pF1u8IOMI%2Fh2a5jcOTWHyMQevc5lLKxjkog0Md7kt6MUcdoPUXs32a0CvuuRifIZGE09iixxuhzkEtyY0m6rDRsR5GGdnjhxEn5%2FOk0xDxWX96qFaeZExQLOuVAsG47uCuRPXE6%2FgIoK4wn4aozgVX6ArwU4RbiIaSKtevVHw7yabBkPpzepTPPdEEyQQPTCVm%2BkX7cW6fDz8coTffASsvv00kKbF4ZNDGpZ9lt8Fhfn9sFn0mVO5pFlv9wclGU3XePV5a8F%2F8GoieB6A%3D%3D)
