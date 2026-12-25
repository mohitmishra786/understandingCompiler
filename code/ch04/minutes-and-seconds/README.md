# Two results from one division

## Question

The function asks for `seconds / 60` and `seconds % 60`. How many divisions or
multiplications by large numbers does it need?

## Hint

If you know that 200 seconds are 3 full minutes, how do you find the rest?

## Explanation

The rest is what the full minutes do not cover: 200 - 3 * 60 = 20. So the
remainder costs a small product and a subtraction once the quotient is known.
In the listing of GCC 16.2 there is also an `and` with 134217727. It keeps 27
bits of a number that has no more than 27, so it changes nothing.

With a variable divisor the instruction `div` returns both results at once,
the quotient in `eax` and the remainder in `edx`. So `/` and `%` with the same
numbers cost one division there too.

## Answer

One.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkGFqwzAMha8iBIUNHLakkJaUnmEHWMZoFRNMEzlY9o9hcvfZrGsXFsakXw99kh4vomgRY1mweY1oOmxKhcOJ%2B3DqNTZIqFBscJSFeBfIAw2WLhAhsJiedQej4eC1KBBNljs5wHxoueUFL9Ng%2FMNt54o%2BthxbhlQLmOAI8YrAE9TPt9uwSSqfzztO%2B%2BAYKMl5%2FeH7%2BePXT3V3Htj4%2F1nI5E8TWa%2FbSImRHSczaHdPFakv6yqN7OS%2F4sbipYJCfHekcoez%2BuYop19ty%2F0f8FvqTz9PldI%3D)
