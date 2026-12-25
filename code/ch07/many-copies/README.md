# One body or 256 copies

## Question

`stir_row` has about 530 bytes of code (GCC, x86-64) and 256 callers. What is faster: one copy of
the body that all callers share, or a copy for each of them?

## Hint

A call costs a few cycles. But code has to be read from memory before it runs,
and the memory next to the processor's core is small.

## Explanation

The copies together are about 150 kilobytes. The memory for instructions that is closest to
the core holds 32 or 64 kilobytes on the machines of this book. When the 256
places run in turn, each copy has been pushed out by the others before it is
needed again. The shared body stays where it is.

When the same place runs again and again, only one copy is in use, and the
version without the call has a small advantage.

## Answer

It depends on how many of the places are used at the same time. The compiler does
not know that.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVVGFv2jAQ%2FSunoEkxhZaEllI6kKqt0yaVUbWdqomwKDgOWE1tlDhQhvjvOyeuU6ZN2sKH98Ld2Xf3LrdzcpbnXIrcGUx3Do%2Bdgddy0kgsimjBnIFDnZaTyyKj%2BqXBBU2LmMH7XMVcqOPlKBBqu2IxS2AteQwbmT25BZq6fqiguSaXgWCieIYd3H95uL6HIfhnPdjrv18Uy0QZAU2KGSjIuWL5tHScoUeDJ%2FrgD5Pb73DShFWhIAIqV1uQCaglg7mMt4CXSWARXQKN0pRl0DzBUAzkgsHnySM6pJqGYaRUxueFYmHoulG6ibZ5WBkJwRCW5uww8rcQId96i5gngagD7h%2Bub11OYD3lMzgaVjgaQRd%2BIHc5HIFH4B14vbI2E%2FVp8u1OR71GV1j5Wu6%2F4V2iL81VpDgtkyz7niuehZncHPQ%2BELtAAD7lJR1S4anBvkHPJ%2F%2FqtddXoxJawqQQVOnBQSUiBdiMBHvPBUisChWfs6xVybLhaqmFQ3WOD8TRQrtPBEwxVSE4AmGjcThEOD3raafsaucFjZd1vThhsK%2BP%2FHo1ro40x7Rq093k0R23YElg7C4bjY5Bz6BvsGvw1OCZwZ7BcwJBUDXs8CmtfeN1YTAyODdIDcYGmcGE1Ile3dy4Y%2FKab8cyzzLfsq5lp5adWdaz7M9ZG2Pful1YFlk2t4xaFlvGLNMl6NS1qkj%2F9l3jBthpN60U0XsAFwyVzyuOn269hBy68Ho%2BmuRKVdvJaU98aCdCtlXGWHvNqJIZ%2F8mgjbtoSL1zZ9%2F6%2F9iP5XKpj5jh7xdUJnms)
