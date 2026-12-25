# The first byte of a number

## Question

An `int` takes four bytes of memory. Which part of the number stands in the
first one?

## Hint

Write the number `0x12345678` into memory and read the bytes one at a time.
Two hexadecimal digits are one byte.

## Explanation

x86-64 stores the lowest part first. The bytes of `0x12345678` lie in memory
as `78 56 34 12`. This order is called little-endian. Arm64 uses the same
order on all systems that you are likely to meet.

The order has a pleasant effect. The lowest byte of a number is at the address
of the number itself. `lowest_byte` therefore needs one load of one byte and
no arithmetic, and it gives the same result as `x & 0xFF`.

`store_number` shows the constant inside of the instruction. The processor
writes all four bytes in one step.

## Answer

The lowest part. `lowest_byte` is a load of one byte from the address of the
number.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UO1qwzAMfBWhX2lIoU7XD1L6DHuAppTUEZkhlY1lbyuh715noZSOMemXpLsTdwMKiRjLgtVhQNNipQrsG%2B5i0xFWqLFAsdHrcYgspmNqQX80Hnr7RRJO52ugTCeFAIYD5G5W81AzpJq2r6x8xAvsIfvzOnO7iespRM%2Fwgz4sjml7q7nmT2takGA9nThezuSz309zl8QX36pcvq3Wm%2B1ETC60vTjTk386Rd2pdZlO1oUpApy%2FlzCX0O612uCteOD0mEi5VNt%2FwMfUdxYdbXs%3D)
