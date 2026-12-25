# The swap without a third variable

## Question

Three XOR operations exchange two numbers without a third variable. What does
this save?

## Hint

Follow the listing of the plain swap. Is there a third variable? And what
happens if both pointers are the same?

## Explanation

After `a ^= b` the variable a holds the places where the two differ. Applied to
b this gives the old a, and applied to a again the old b.

On paper it saves a variable. In a listing variables do not exist. The plain
swap loads both numbers into two registers and stores them in the other order.
There is nothing to save. The version with XOR has to follow its source, because
a and b might be the same address, and then each step sees the result of the one
before.

In this case it also gives another result. A number XOR itself is 0, so
exchanging an element with itself deletes it. `show.c` reverses an array of five
numbers, and the one in the middle is lost.

If the numbers are local variables, a compiler sees through the three XOR and
renames the registers. Then a swap costs nothing at all, in either form.

## Answer

Nothing. It is slower and wrong if both pointers are equal.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UdFqhDAQ%2FJVln3qiPbTQFst9Qz%2Fg7B0xiV7AbiSJtSD3713jydWHNnkIkxlmht0JvfbeWPJYHic0Css8xU5QO4hWY4kSU%2FR2cHIGX9Yo8KPoz30nDD0YCpCIFOJb7yqaKgI%2BM7adggOzb8tXImZUr6hmxAqG14oquht%2FW%2FenLXuctianbcLKRs99AgIyqEE0QTsIFw1htDBqp2NUr1UK3rIgA%2FEIyb6iOfBGnZVpGpaS1LHPrc6vNjFu7RKrrE02jNNhcLRUWarxRKX97E2n3X3qKNv8uWDK9mFZB2bvBWQ%2BqIPMX%2FCarjo5b6d4yl%2F%2FEX%2Fw%2FQGzCI%2Bb)
