# A load from an odd address

## Question

What does it cost to load 8 bytes from an address that is not a multiple of 8?

## Hint

Draw the lines of 64 bytes and look at where the 8 bytes lie.

## Explanation

Inside of a line the processor takes any 8 bytes at the same price. If the bytes
lie in two lines, two lines have to be read. If they lie in two pages, two
addresses have to be translated as well.

`memcpy` with a fixed size is the correct way to write such a load in C. It
becomes one `mov`.

## Answer

Nothing, unless the bytes cross the border of a line.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNptUFtOwzAQvMrKSKhtHEQCKqgPrsABCKoix0ktObuWHyCIenc2SaH9YP0x8s7OjDSDCDoEQxjE5m0QphGbQgpbY5fqTouNUEKKQMmr8XNjUNnUaNiF2BiMd8eXCq%2BX3mA3LStMzK8fDxFC6g%2Bf5JuwUBwTQR1rDysnwRJ2gGcMUbtlhUOFwPMnjhRrC3u4lzB6bGe6JQ%2BLSWZGbsuwA2TIsiWcLcbpda%2Fc1%2BJ2lEpwkPHhaoqSEMy3pnZyXW4vkjkw21%2FHnWbwOiaP8wUzvOVuFPXOWO0v%2FQnVFeuSKXJxLlbkryXkLVIevdb5h1aRPMdDzjXuVfEkTvJXq8buy4fi%2BX%2BDhJ6szS2RC1fyd34%2Fz8uSPg%3D%3D)
