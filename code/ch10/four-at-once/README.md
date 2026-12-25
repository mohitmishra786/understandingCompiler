# Four choices with one comparison

## Question

Numbers above a limit are replaced by the limit. How can four numbers be decided
at once, when some are above and some are not?

## Hint

A jump can go only one way for all four.

## Explanation

The comparison `_mm_cmpgt_epi32` writes a mask for each of the four numbers: all 32
bits, or none. Then the formula of the example `mask` chooses for each number on
its own.

There is no jump inside of the loop that depends on the numbers, so random input
is no problem. `bench.c` compares it with the version that decides one number at
a time.

The functions need an x86-64 processor.

## Answer

With a mask for each number, and no jump.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqFUv1OgzAQf5VL%2FQc2cIJGzb5ewQeQhWApeEl7JbSQxWXvbouwOZ3x%2BKM5rr%2BP692BGWEMajJs%2BXpgWLJlEjFZUN0VtWBLxlnEjO5a7pMbJC67UsBaKIVkW6Tb921GGfUaS5Co0OaaROBqMNtHIDXVQBH4XGljw4wOGYGLSrcQDGWEDdyt3LEGcsd8Hn7d8IEVBPtX3MF2gsO3GCqbobLK6PjDR%2BVc%2F20EFjMgQAMFqE5abKQAXcEDzBYnj3mukvQZQTmRXKncCJvkosH7NBg4Vv%2B0AvMNPIRwOLueGPuRUeqi7HKD7mcQcDcFe7oyC4M9zAHDSeY7vnjTvRg5uGpqO9rqI1DhyvdWSAlvaE0Ezh25mQyNTTyTvm5HcZ8UVI7ZQO%2BpossHv4gRQtpeovpLx%2F7drG7Fqc1fDXrIiDgOY3Qrx7VqUIr2vJaM18lj6kq6sV%2F7yuKXFOKKdGxbIeJecKeDHwJiY8sNT57YMZqw3K90ep88Xye4ht257xOgie6G)
