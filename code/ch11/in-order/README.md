# Which rounds need each other?

## Question

Three loops add a neighbor to each number. Two of them can be done four at a time.
Which one cannot?

## Hint

Do the first four rounds of each loop at once, on paper: load all, add, store all.

## Explanation

`add_previous` reads what the round before has just written. If four rounds load
at the same time, three of them see an old value.

`add_next` reads what the next round *will* write. The old value is the right one,
and a vector load takes it before anything is written.

`add_eighth` reads a result that is eight rounds old. With four at a time it has
been written long ago.

## Answer

`add_previous`. A round must not need a result of the same group.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkltqwzAQRbcy6Cvxg9QOtMap19AFxKYIS7EFyoyR5MRgsvdKebSltGlGHxcxd9BhrmZmpbWK0LJyOzMlWJklTHPsRt5JVrKWJczSaNpwOZASwIV4H4w8KBrtQqGDaEpAE3aAS1hFYCQXFo49d%2BB6CZpbB4ZGFHA05CREqxrnGsHXjgwszqMKKsg2Xl4BvcTx8uIINW1VA3EVFFLImk2Npxpr%2FKRBObkHSILtRqK09jjqHs7TFSe8eQ8p%2Fg1Jqq53%2FT9QysLZd4GyQFr8jVM8tJ3iiuJTa2k%2FKC3NV7Ks7bLn3LdocJfIWfq2htQ6UbXZCzslN18bfkC%2Bzoof5hzSHVI6oiGtU0002G%2FjjT8fCLa2WA%3D%3D)
