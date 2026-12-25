# Ask the program itself

## Question

Six mistakes that are not defined in C. Which tool finds which?

## Hint

Build with a sanitizer and run each one.

## Explanation

`-fsanitize=undefined` puts a check in front of each operation that could be
undefined: overflow, shifts, null pointers, and indexes of arrays with a known size.
`-fsanitize=address` watches the memory and finds reads behind an array or after
`free`. `-fsanitize=memory`, which only Clang has, finds values that were never set.

A sanitizer sees only what happens in this run. It needs tests that reach the
mistake.

## Answer

No tool finds all six. The first two together find five of them.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNk99v0zAQx%2F%2BVwwgtKe7WdCuMdpnEAw9IYzwAElJTTZ7jNCeScxU7%2B0HV%2F51L0i5VCxLOS%2Fw938d357u1cMY5tOTEdL4WmIppJEWhaFmrpRFToYUUztaVbjZnA%2FiGT1Ci8%2BqXcafwSekcLBlAB6VKDTyiz8HnBipc5h5UtaxLQ97xoeL5FAZnCb1G0kXNZ68KLNG70%2Fx6X3Q%2BRXusFXh%2FJFZIy1ZMiAPyqAHJw6pCbeYXC4hhfS5hIuFSwofN7OBYyRkEOlfVLh3ZyhQmtE4IeDXbe0u1kzC4t0%2BzTnWcIicdbL1C2J7Wyhk4sSdTqIyvK4LPt9%2Fvvnz8CUOYwFugGRwsLqZ9MFVW2Me2Lj0Ee0iXDC2OvHsIUmqeDgiuJ0RwdfWX2%2FcJLsfMHxAyJnDSXMRSFYXVwUUoIauMCVgNZzt6U5guO%2BY05vSAQ30kpSn16jm4%2FXFzI7vEJAQOf5s7H1IIcQyNqSVRXRQvoNRkqi78tNu1L5NBQHAN0SjsxWa1z8UxT0ajWW%2FZ3t8ZG6%2FRv8vR3m74XcCZviabhDZN%2F3SNgxQ0P9zcWkLbQoMBbx72WocDbMzwKobz8CiS8TY4LgL5LEjEmzRhvJBdVzasebSYjxYSlLfYCeNFGIazNhCeSW3LFRam6udW6GX0bswmu%2FLdQIvh1zEMM6cIPZc5rrlTMiR%2BoyFPVKyj92Ijd866GfrxeXT5n4QXcegrtYq5SfaoC%2F7%2BAMY8S9o%3D)
