# A value that comes around

## Question

Which value has a variable at the start of a loop?

## Hint

There are two ways into a loop: from above, and from its end.

## Explanation

The first block of the loop has a `phi` for each variable that changes in the loop. It takes the
start value on the first round and the new value on all others. In the finished code nothing is
left of it: both values are in the same register.

## Answer

One of two, and a phi function says which.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNplUMtOwzAQ%2FJXVntI0obhIgALlFzjAremhuE6wcNaVH1yi%2Fjtru4VKrA%2BreexInhm98l5b8thtZ9QH7ESDZk9j3I8KO5TYoLfRyQRWNbx%2FKhiiMcoHsAMQfET5pYK%2FgXrVk6ZwUSvJoQESUxdPkwEtepp7Ap4EJ8umDdw%2BFWqwDqrE60zyegbitVwuiiHfDVCVyK3ewUvOuJLTnGN%2FXed4p0J0lFVmTj3x76Sdjtoo99cAylHcr1myx1CqwfZVQOvDYSPFA56ai0%2BmptZ34vG%2F%2BQ1aNenQGvM9XZ3u%2BP0Au31ykg%3D%3D)
