# The lowest one

## Question

`x & (x - 1)` and `x & -x` both have to do with the lowest one of a number.
What does each of them do, and why?

## Hint

Subtract 1 from `1011 0100` on paper. Which bits change?

## Explanation

The subtraction has to borrow. It goes through the zeros at the right end, turns
them into ones, and stops at the first one, which becomes 0. `1011 0100` becomes
`1011 0011`. Above the lowest one nothing has changed.

So `x & (x - 1)` keeps the upper part, where both numbers agree, and clears
the rest, where they are opposite. The lowest one is gone.

`-x` is `~(x - 1)`: the same number with all bits changed. Now the upper part
is opposite, and only at the lowest one both have a 1. So `x & -x` keeps this
one alone.

A power of two has exactly one bit. If clearing the lowest one gives 0, there
was no other. Only 0 itself has to be excluded.

Rust's `is_power_of_two` gives a listing without that second question. It
compares `x ^ (x - 1)`, which is a run of ones from the lowest one down, with
`x - 1`. The run is larger only if nothing stands above it, and for 0 both are
equal.

Processors with the extension BMI1 do both with one instruction, `blsr` and
`blsi`. A compiler may use them only if you allow it, for example with `-mbmi`.

## Answer

The first one clears the lowest one, the second one keeps nothing else.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNke1qwjAUhm%2FlLAOxYKWpsI1u%2BmcXsAswEmqMNZCelHxgN%2FHel86vWce2%2FElyct735TzZESedUwYdKeY7olakoCOiS6xCWUlSEEFGxJlgRXe5Vyh0WEl4cX6l0I83M4YMQzxOcu7BoH7n2myl88NzsU0Y7hhCXFb6YBFaGEDaPjPcX6m3ym9M8P80GLaQAk1OLrEZlONN1Fpu1txvze8Od1PIYPDlczZLYBqrB8s4tzB1o7S0FzZEVPQhj0%2Bm8QdoJH3LIY04poI%2Bkv3o1Cc6hvmEPt0218tafZMsTqL8CrwNzl%2Bxn6PhdXzXcsGwCUuQrZdxFEZeGYE19sfn1g3bAsIkTyCdwdIYDUcI7biPKjli%2FDul0aWQnezwTb2UuF9CvC2VVljxD2mNO2b8zNVSmmVZj1XHZrH%2FBOes3P8%3D)
