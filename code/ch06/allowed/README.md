# Permission to change the order

## Question

How do you tell a compiler that the order of the multiplications does not
matter to you?

## Hint

C has an option for the whole file, Rust a method for one operation, and Zig a
setting for one block.

## Explanation

`-ffast-math` gives the permission in C, together with several others: the
compiler may also assume that no value is infinite or not a number. Rust 1.100.1
has `algebraic_mul`, and Zig 0.17.1 has `@setFloatMode(.optimized)`. Both of
them apply only to the place where you write them.

The permission is not an order. Compare what each compiler makes of it.

The test accepts a small difference, because another order rounds in another
way.

## Answer

With `-ffast-math`, `algebraic_mul` or `@setFloatMode(.optimized)`. The
smallest one that does the job is the best.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVUl2LnDAU%2FSuXFBadVTEOdEu2UwqFfSuFvqoMWY02EBNJ4lTm47%2F3OjrdmWEf2rzE3NwTzzn3HIgTzkmjHWH5gciaMBoRxXU78FYQRioSEWcGW02HRhnuobemHiofVIjyMNdWYwTK6BZ0WOhDoQHXfOON5wo2QJ%2BXqrEQnFslVtNn3D6Dxu3xMZw7pjWjVhsYc1kuSCv8YPV8haVToZFbZbpeKmHf%2BJOqpR8zvDK9n4WR%2BEcGcdNw5%2BOO%2B18QO19vKvpETtEFU02aszX99I%2FA8gLNbuyyg%2FM3jum%2Fdo0MHvJmnZUhxF8AP2DxaUykFzYIk8aoOqBJGsHxLDKCh91x1ptw1YpXy2W17QYV7MLwbEChP%2BTabDskoERZ6H54hUE73ggQIz6qoSDfCgJvNLbWTUxWy%2FDWWQSaweDkXtzzuhBHzYw5JSvBWGNNt7X897bn1uNLiF6ovD8LS2mapneeXrm3vnFvL9tr88TYG%2BuvyWPDxD5fle%2FyvyL%2F1Qn%2FMgXwu6lFkEy%2F77CnDpcw7bidnWVn1F0%2BxzxNEo2TOl4GMGVx959B3Kf0id5ph59CCe7EC2YKo2U66ePG8k7EvZEaRzaZU57%2BAHu%2FJok%3D)
