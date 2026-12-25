# Eight digits at once

## Question

A text with eight digits becomes a number. The plain loop is a chain of eight
multiplications. Can it be shorter?

## Hint

Join pairs of digits first. There are four pairs, and they do not depend on each
other.

## Explanation

8 digits become 4 numbers below 100, then 2 numbers below 10,000, and then the
result. Each step multiplies every second number by a power of ten and adds its
neighbor.

`_mm_maddubs_epi16` and `_mm_madd_epi16` do exactly that: multiply pairs and add
the two products. The first one needs SSSE3, so the function is marked with
`target("sse4.1")`. It needs an x86-64 processor.

## Answer

Yes, three steps in place of eight.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9U%2B1uozAQfJWV70dtkrQxiTiUJnmFe4BSWWB8xBKYCNttTrm%2B%2B635SJvkVPhhvLsznsG7Z2KVtbo1lmxezkSXZMPnpM5N5fNKkQ2RZE5s6zsZNj%2B0kbUvFWx102jjOm0eD%2FvMfMatKzHeBzPj8XMVCwdKVwcnjnWuDZV4lgN5yDuInDo5lplzZgCfS%2FlbXnsFO1g%2BD4nfbQcUk6D7IC5bSHGZzdhQEJ4JNKwR8CXMgE6cjIazXvQrLOBh%2BcBG5k4535kBg6GPoFqI3KGzwjslBKUu7yrlaEasVetHnhHG2J21Ulfa2W%2B8DRkhGh6nGoo%2FAuXtQDSNsMpxoY6aJ5TDFo3BX9Q%2BCfwP7ha4igcgT3rkBTqBTmN93eZlHQDJmtJr3oj1akfgBLC%2BCOUpPc2vDkxp%2BIO31U1elr6woxWE9GLZM8BTBK6FNRjfFKqzUKi6fQ9KIXq657gh6Bkmjvie4wtLuJNkjXfi3lskpNOeBWr55qxGs8IG%2F6ebBvjsk4CNRuLr%2FsHEfg%2BrmA2NgnMh2%2Baoa5RzmR0iK57EmGqPbhgqsvgVwwLHYif5T%2FIxn%2BpkmLF4xdNvil%2Fx%2FQeCrh05)
