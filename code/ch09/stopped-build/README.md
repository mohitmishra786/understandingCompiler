# A build that stops

## Question

A header in a file has 6 bytes. The struct in the program has 8. When do you
want to find out?

## Hint

The size of a struct is known to the compiler.

## Explanation

Two bytes of padding follow `kind`, so that `length` is aligned. Reading the
file into this struct would move every field.

Each language has a way to stop the build when a condition is false. Go has no
word for it, but a constant of type `uint` must not be negative, and that serves
the same purpose.

The files named `price` show a mistake in the calculation itself. The result does
not fit into 32 bits. In a constant, C++, Rust and Zig all report it.

## Answer

During the build. The check leaves nothing in the program.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlk11rpDAUhv%2FKafZGQYtxigVbS6EUeteLXtZBMjE6oRolH7Ad8b9vMnE6I6XLwgpe5E08nudJMiHFlOKDUCh%2FnxCvUY4j1BHRGtIylCOKIqQGI6kb%2FOKCdqZmcE%2BUYlJf7x9KcQ6VrrnwYSmUloZq2DNSMwlTKcA%2Bxs7jrNLwwUV9d842qc06Jlq9t%2Bls3%2BpNE81p5X8UKH5gQxOsioZQFJBFUCK9Z9AMsid2iijIYPepmSpRaAvZ%2FunQj7xj8syIaIuz1E4No%2FbwKH5NIbYEBcW3aN7OkV%2BZrmxIo%2FRKyLtkowyewm0pRrODpb%2BXFbRjzcHgLPJjz2mTTWqTuRTUdqChyiGwSH6Nx746cldDk%2Bf3vuZD8D%2FUEuMkSdbYMau5G0CapDcQx1QSzWL9ObKi47sLE5uViQNvL0V4hIW7APZbMylOOv7Nw50T0dvGenb6gjcQPDoFr03wsuz5laUP4XGhe5ZykMHfXcw%2F6Tgk%2BBavbFzg3qxw2%2BGSdiT0w%2BbQEy7cWef9OEhtt8QIRRpWIhc6hafjfxZRaqfh6yq4wHtY7sGx3a8jYVW6OMggBl%2F7%2Bs3fBF94msPQLW%2BMoMdu7PGYfuRtO5xmyTfg7fwHwEJSfQ%3D%3D)
