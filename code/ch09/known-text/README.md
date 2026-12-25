# The length of a word that everybody can see

## Question

`strlen("fragile")` counts to 7. When?

## Hint

What would you need to know about `strlen` to answer while the program is built?

## Explanation

`strlen` is a name of the C standard, so the compiler may assume that it does
what the standard says. For a text that is written in the source it can count
by itself. The same is true for `strcmp`.

`-fno-builtin` takes this knowledge away, and then the call returns.

## Answer

During the build. The program multiplies by 7.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNUu1ugzAMfBUr%2BwOFTtBO%2B2jLXmEPsEwVTQKNlDooCZqmqu%2B%2BJFCVTt00%2BAG2z5fzxUdihbVSoyWr9yORnKzKnKga275uBVkRRnJidW9YCO4kMtVzARvrjMT2fv9KkaJEB6reCbX9lNztkxAz3UlhU4pHiuAfI1xvcEzDDAIo9SxKYEJJY%2BpWKkFJuqZ4CpzW1U4yGKi42OomYV6lj%2Fa1gRnTPTrzdeGXDSSejh26ZKzlQAkPlFBVUKQDbCLl4WX9V2tjfm9dLtdXUxVn1UEul7Xa%2BoGQiegE9oedMDecGKY6nzSDsigKyEb8lHHi7U8fYimHW46HXOyBKgoMuUab6DzImPSfzdjn%2F7NsMunQmVVXFxVPS69nj8BBrV8Vpg%2Bdv0hzWSfC2vJx4Uu6c8OekfnbAubW8YqVT%2BSUn3EsrN1iWT7%2FB3ybtEE93%2FVSOYmTpg%2F%2FfgNkDe8a)
