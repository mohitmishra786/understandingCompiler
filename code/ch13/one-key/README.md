# A lock from one exchange

## Question

Build a lock from a single number.

## Hint

Exchange the number with a 1, and look at what you get back.

## Explanation

Whoever gets a 0 back has the key. Whoever gets a 1 back has changed nothing, and
waits. The inner loop only reads, so that the cache line can stay in all waiting
cores.

The exchange acquires and the store releases. So everything that one owner of the
key has written is visible to the next one.

## Answer

An atomic exchange and a store.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkk1v2zAMhv8Kp13iwHZjF2gHbx126mnAgO4yoA4MVWZsIbaYSkrTNvB%2Fr2THaT7QYjpZIvnyJR9vmUFjJCnDsvstkyXLkpA1XFVrXiHLmGAhM7TWwl%2B%2BSiWadYnww9iSW2qliOufucrVxRRmGdgaYYkvULt6A6T6hw1vmhiSDAy1%2BEClDxuQNobpRa6eSJZg%2BRILVzgZNAupLEzdPcjVNlfgzqaWDcIYx2fhW6D7WDVSSDtxySEkIbTYkn4pSJeoCy4e11JjEAwa5zoN8fJE40hAY8OfsTwU8Od7rjo%2FdO%2B9kk9YPHCx%2FNj8LmAs6VPLs%2FOOyA0GQwu3e0HtylnW73yYqJKr1IVoZQdwLPqTQuSQ3IjkmnXhmCc8x%2FQy%2BfZJ8nxMT4%2Bwv8rqELwzTdrCQu1RFS7Dj5DBVF6mAfS7OIb1a5j7rt1MXEoI%2FcDxP1FXPap4xANfbmAWjMXnAr8dpUOFlhRZUlLsK7uhtNtxeXe7h%2FOZ3V2bvx7PQR%2BHJv4fHK%2Bz5Do52TDcDYW33FiIFk7eRgvNW4xW5P4P1H7x8%2B4NSIQmzw%3D%3D)
