# One ticket in five languages

## Question

A ticket has two flags, a price and a seat, 14 bytes together. How many bytes
does the struct take?

## Hint

A `double` wants an address that is a multiple of 8. What has to be between a
flag and a price?

## Explanation

In the order `paid`, `price`, `used`, `seat` there are 7 unused bytes behind the
first flag and 3 behind the second one. That makes 24. With the largest field
first there are only 2 unused bytes at the end, and the size is 16.

C, C++ and Go keep the order that you write. Rust 1.100.1 and Zig 0.17.1 may
choose their own, and both arrive at 16. If the layout has to be fixed, Rust has
`#[repr(C)]` and Zig `extern struct`.

## Answer

24 bytes in C, C++ and Go, and 16 in Rust and Zig. In the first three you sort
the fields yourself.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq1Vdtu2zgQ%2FZVZFllYjWJYSuou5DooUKB9TNH2zTIMWaJsIjIpiNS2ieF%2F7wwpxVRiB7tYrB8MkTycy5kzwz3TXGuhpGbJYs9EwZIoZFUmN2224SxhOQuZVm2T0%2BKNkHnVFhw%2BaFOslarG29tUplKbps0NGJHfcwP7VAL%2B6BzqTBQzty5Uu6441I3I%2BcyDtJr3ECENaJ4ZXB5mnmGtGsOL3vAJQ97FU659P86wb2OlylGODKCJQR5vTQiVkhsQQSo73w03bSPBLMRy3Adw8Ay6SFen7XZp%2FAu7SH6udrWoeHMsEMs30TTGI1UbVzl2dRfDFdZknkfv2WF5CB0yHpby8vJ0MXO8WfDSL%2BWPQSn%2FO%2BPaZMjqKtOaN2akxSNHcpyTAOZziKYhpBjbjq9V8QDbTEO%2BxdCRLrPlXUVSFrwwpcpSc%2FNkLLRBWZN%2FBbbS%2FJfhyGzKPqXMRY3OV3ldjwLY97wPA5rBWepfYf7yMp543F8PuG9abXzy63YNJ6mmA%2BIxsRSG3iaRn0A5vfE2ieEXSGIgAXEdh5023ywaXjejT8EylZ7jz%2BLXsan%2BH79SrXZIQsU7z4NilLLrv0aPXIF1An8uHB8ziCaTyTIEkaA3LE8AV7cURR9wd2Mh4MJBXd%2F8Y9dkU5PrkmhwyVgf1lvvRZRQOpqQtSJJdnyXJFZBqkySD5bCW1TSAXil%2BRmUy8jCXunqJqI0nonLE9TNQFAbNZBTlt%2FjPuwyISl9satx1sAIv7Fryh3%2Buc9W6qzktAoIZx7qvrl6VewJSEpwTWxXRCyUlcrM9IY2qPzHY6q7HQjXccd%2B2crcxkI9RpC%2Fswb6uUprjGj8tcEr5ShlX9RTOQEuClg%2FGI5KsDFcFKETif2yfunDurwoUrTFQpuZcZmNv7tONgGi3c5dPyHMmEyePiAXwdCSd0x%2BT96zw4aYNCiU5xHAH3OIbxwBRKkUOWabSYUTrbH6w4FGh4cBJZVElLq3Z%2BfnUBXF06FYPKm8G0jlUWx8rbgnqZs6c6%2Fsto9fjIDn7f%2Bi9Qdt341cq76uyVboH3UwaKtu7H6kvbvj3O3kc7zvpru1UApeFU%2Bz4JQ1%2FVOYfAsOGfSH9JvA%2FBY%2BOmN3x6ciZZQuEh0eodFZqJ0uA2x8DkscDaF2OpxBE4FH9OG1l%2F9xEr2Pno0I%2BMYrnmn%2BOcMnBjWwPPwGw5ZEMg%3D%3D)
