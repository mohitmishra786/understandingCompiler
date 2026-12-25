# Conditions become jumps and selections

## Question

`shipping` has an `if`, an `else if`, a product and an addition. Which
instructions belong to which line?

## Hint

Write down what each line asks for: a product, a test for zero, an addition, a
comparison. Then look for these things in the listing, in any order.

## Explanation

Without optimization (`-O0`) the listing follows the source line by line. Each
variable has a place on the stack, and each line loads what it needs and
stores what it made. This version is long and easy to match.

At `-O2` the same work is there without the stores. `weight * 3` is one `lea`.
A condition needs a comparison or a `test`, and behind it a jump or a
conditional move. A conditional move has both values ready and picks one, so
the line `price = 10` may appear in front of its condition.

## Answer

The product is a `lea`, `if (express)` is a `test` of the second argument, and
the smallest price of 10 is a comparison with a selection.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9kNsKwjAMhl8l5MrDBuuGB6Z7Bh%2FAeTFqrIXZlbZDYezdbV1hF4rpTfL%2FX0KTAS1ZKztlsTwPKK9YsgTbRom%2BEYQlckzQdr3hoZDKgb1LraUSi1A8SYq7SyDk9NLGz1rWaqgV%2BAiiNpITVBGEFRSHaN5gMXdAjAlfV8A2kaPW0geerCOw7Iv3eBZxQ643atK9NNbK%2F593Dy1bMvOOyAXb5t7qtJuWx%2FSUQ2rdteJsh2Pyh8t%2BcTzcLC%2FY%2Fs%2FQi39v%2BDdwNQ%3D%3D)
