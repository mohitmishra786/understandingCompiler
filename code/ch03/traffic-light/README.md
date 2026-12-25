# A switch without a jump

## Question

A `switch` with four cases returns four different numbers. How many
comparisons does the program need to choose one?

## Hint

The cases are 0, 1, 2 and 3. What else can one do with such a number besides
comparing it?

## Explanation

The case can be an index. The compiler puts the four results into an array of
constants, and the function is one load from it. One comparison in front
decides whether the number is in the array at all. It is an unsigned
comparison, so it catches negative numbers too.

`act` does something different in each case. It cannot load a result, but it
can load an address to jump to. GCC and Clang both do this for the five cases.
GCC stores the addresses themselves, and Clang the distances from the table.

In Rust `match` must cover all values of the `enum`, and no other value can
exist. So no comparison is needed.

## Answer

One, or none in Rust.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqFU11vmzAU%2FSuW8wISkfhYt8lR%2B5JFfYlWKS9TFSJEzR216tjINumqiP8%2BbCCBFG1%2BAPueY9%2Fje4%2FPWIPWTAqNyf6MWYFJFGCei7LOS8AEUxxgLWtF7QJEfUScla8GndFu8yOwn%2Bx5s90%2B%2FQrQ426z%2BRmgbomaVSpSwYRBGqgUhfZGu7mfinMqUDv0OzP0FXncR32E5hrswQQpMLUSKAlXU6RPeSHEY9zJuEJ3Y%2BxmX9JjTffrozZbY8WfJCuQNrLy7Mxf9ZESTKYgLz6m4UKxE0xDLyp%2FuwnRnPNMgzoxekV6LKfGswVzNZqpkAtPqhSSTp%2B%2FanNB%2Fja%2Ba0RGSucIMek1z4EJ6dXPgV%2FI9B43nMbVrzUOlceKcVBXc2FaRl%2FjFpKV6VyHl08xWmpT3NPoG26CgUetCeMk%2Bv4P8mGgxxPPqlqbsW0XewWV8tb%2BIRWLfQHu0msuBQRoLasPG6%2FqF%2BQMuu3s3d1kB0VwmT0D5%2FK9Xz8qANHPL4BzzWIvZHZs1XAYzv1joPVVitcpRr%2FF8CAypbueki6pj5YPiCXxkPyY27bzsR47HJeQVhC6f2jfRjAHdZIsIf6MO%2B0Ou%2FsMXncmwf%2FbqaIoDMObFtnGHJq%2F6KBeVg%3D%3D)
