# A branch that nobody compiles

## Question

A file stores its numbers with the highest byte first. On some machines the
bytes have to be turned, and on others not. Who asks?

## Hint

Does the answer change while the program runs?

## Explanation

The target is known during the build, and so is the size of a type. With
`if constexpr` the other branch is not even compiled for this type, so it may
contain code that would be wrong for it. Remove one `constexpr`, and
`static_assert` stops the build for a type with one byte. In Zig 0.17.1 an ordinary `if` does
the same when its condition is known. `cfg!` in Rust becomes `true` or `false`,
and the optimizer removes the rest.

## Answer

The compiler. The program has one instruction for it, `bswap`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqFlEFvozAQhf%2FKrPdC2iQNpOpGdFNVWqnXSru5lQoZMhBLYCPbbGmj%2FPcdQxJC2m45RGJsv8y875ktM2iMUNKw8GnLxJqF%2FpgVXOY1z5GFLL28ZGNmVK1T9%2FpdyLSo1wg%2FE2HvItm%2Fp8auhXS1SFosq4JbVy24MbCi6goyrco4EwV6K2hGcHUBsi4T1AaEBLtBcGtgLNcWXoTdtLWNyDdoLCSvJHdxFcltJIEekUFKXVtsKg0e%2FXcYolwLLsNQciv%2BIiyXMCgnIh91Z92j0dZaQnPblbAweK4p3lBl3mrklPwvjm77ZRrAijSmuVHbocr1GCKmZPEKPnC5hut2LBOx0e07%2BThOalFYIePEvPBqHnjNYdcukjtnMzYWaWfEfkUMajJ%2FHsRkndLrOK0q71ghs7cH2R4CyTmldyKLuHP7qLH4SoICkqqyooruY8Ry%2FyagFVXZLl5s8hjAhJAsKVPBjO3Gn2%2BcDTY%2BH7YGg2i%2Bifw0mi062JsGS7gXZaWIQMT2tc7mSGbdCA9uAte3FSXCKgT7WuEYmhAI1gr6nHn789O0qqdcp5tpFymvZTqlXIHScO9IP%2FZ5OY%2FJ%2FvXeWfuHgHY49xxdo0B9texoLo%2B6qOfByP0cOjlxv22dlqjbD0RaeAeRBWksPpVY9AofQ3yb%2BT%2F8MzjwGwvkBh84%2BT3JVCnsJNO8xEmlKC6oT4jNB8R0bezga%2FIkVVzSeoHPkazqBAZpPBiizdGPyd2pJe7CZvk3jz4ZOdq4w0LoCbnICTdltoHd%2FoZCM3UXKW6vHLHb%2FWds7fuz2exsbjfW8%2B4fTfGxPQ%3D%3D)
