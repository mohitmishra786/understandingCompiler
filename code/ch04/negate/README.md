# The other side of the circle

## Question

A negative number is stored with ones in front. Which bits belong to -5, and
how does one get them from the bits of 5?

## Hint

With 8 bits, what do you have to add to 5 to get 256? The ninth bit does not
fit.

## Explanation

Eight bits can count from 0 to 255. The next step leads back to 0, so the
numbers lie on a circle. Five steps back from 0 is 251, and that is the place
of -5. Counting on or back works for all numbers alike, so one adder serves
signed and unsigned numbers.

`~x` changes each bit. `x + ~x` has a one in each place, which is one step in
front of 0. So `~x + 1` is the number that leads to 0 together with x. This is
-x. The compiler knows this and writes `neg`.

One number has no partner. With 8 bits, -128 is on the circle and 128 is not.
In C, `-x` for the smallest `int` breaks a rule of the language. In Zig
0.17.1, `-x` stops the program in the safe modes, and `-%x` says that you want
to go around the circle.

## Answer

The bits of 251, `11111011`. Change each bit of 5 and add 1.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9kNtKxDAQhl9lCAhdbMBUcKHiMwh6aZcSkmkMtpOQpBi21Ge3pXiqsLkY5vAP83%2BZWMQYraPI6peJWc1qUbJekhmlQVYzxUoW3RjUWowUrSHU0PXWt5J0K7Uuvrv50NDUECwvYBoDwUeGaxD3Dc0NNWQpwWBpjMWa%2FVfzvCmXk8oN3vYYfmwxZcRdtYycT5tfxh8r4DHpByWObD7N5aas%2FgCcrfmNgNm7kKCjzUn7HqT3lkyRa7C31WENsLN1lb8I9tvqFdUb6kvLF5nON%2BIodkzwhD3KiM%2ByQ%2BCdG2ziXZADcu%2BWf8Owop7mT1ltkuI%3D)
