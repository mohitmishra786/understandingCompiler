# First used, then tested

## Question

`copy_all` tests its pointer after the call of `memcpy`. What is the test worth?

## Hint

What does `memcpy` promise and demand?

## Explanation

`memcpy` must not be called with a null pointer. After the call the compiler knows
that `to` was not null, and GCC 16.2 removes the test. This is so even if `n` is 0.
Clang 23.1.8 keeps the test here.

The tree in `wrong/` tests `this`. In C++ a member function cannot be called
without an object, so the test is always false for the compiler. The recursion
then runs into a null pointer. `cpp/` has the version with a normal pointer.

## Answer

Nothing. Test first, then use.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVUutOgzAUfpVjjQsMZgYmapjbK%2FgAYhZSCjSWlrTlx1z27p4WcCPeIr96zvl6%2Bl04EsOM4Uoakr0cCS9JlsREFLLui5qRjFASE6N6TV1xzSUVfcngyVjNZX3b7HKZSy4tUNUd9oUQAW0KDUurYmxJgwNfV1q1MRj%2BzvYWZJjLYy4Bv5a1tDsEDj5AZLgZJryC4MqqcKjcp5nttYRVMiLGeo3laUaDNoy%2BsfKfVP5%2B8GeycypoGVVtxwXTZ1sJrZP7FEeqs4PfZPWcwsrYckuTB3KKJxx19qd3yeMv4NcJns7TiqLv86J4kyufFkbXU1SusD9K9%2BelYJWFLcheiM7qGJaa181FZwoGbXbuBeFgq9O8mfx3m7Lscjzz1zbcwPZz41ev13NDE4jA0VrtxpUReFJTfRl9W3AZnOP0mgQrqhiUbRjq0UrZaT0eb0e9iwHkW5Pihb8ygtG6LOvwf7dVkJOb0q82Ob5LxmsDmfC39L%2BG77OMonQNGK1L9PX0AQveIo0%3D)
