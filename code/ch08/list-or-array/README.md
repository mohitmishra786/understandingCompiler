# The same numbers in a list

## Question

An array and a list hold the same numbers. How much longer does the sum of the
list take?

## Hint

For each number, ask what the processor has to know before it can load it.

## Explanation

The address of `x[1000]` is known at the start, so many loads can run at the
same time. The address of a node is stored in the node before, so each load
waits for the last one.

If the nodes lie in order, the next one is usually in the same line and the wait
is short. If they are scattered, each step goes to the far memory.

## Answer

From a few times to more than a hundred times, depending on where the nodes are.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNUv9qwyAQfhXxr%2F6IsGSwjbTdK%2BwB2jLE2CDYO9GzZAt992nSshS60VM5%2Fb6785Oz50GHYBACr7c9Nw2vy4JbCW2UreY1V7zgAaNX%2BRDIR0UMsNGs3wFLNoUWoDtajbhFaNlJ2qgTcE5rAEI8floTaKbSjXSb7ObTKOm9%2FLqEDeCiK8YN5LiH6u2gn4ghJGnZhj1dFB7Qs9mKuTQT6sR7Vj8fuWxj%2FHKgrg%2FJuNcUPYx0ftuNmP9kPyBnYMyAJrdmkNxyeU9UtzX7PwWlnik8OmO1%2F%2B0rV235UiUKHY0N5%2BKjYuIAKMhrLU5aEXrzrZkI1GxU%2BcrPxTVX5T9RPZdv9wtMcvMxgkdrhUV0YVJtn8YPaHjMoA%3D%3D)
