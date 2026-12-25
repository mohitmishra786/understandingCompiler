# A point that has to stay

## Question

Both functions build a `point` and take its address. One of them calls the
memory allocator and the other one does not. Which one, and how do you ask?

## Hint

Who can still use the point after the function has returned?

## Explanation

A variable of a function normally ends with the call. `newPoint` returns the
address, so the caller will use the point later. It has to live in memory that
outlives the call, and Go takes that memory from its allocator with
`runtime.newobject`.

In `lengthSquared` the address stays inside of the function. Then the point
needs no allocation, and here it does not even need memory: both fields are
in registers.

`go build -gcflags=-m` prints this decision for each variable. "escapes to
heap" means an allocation, and "does not escape" means none. The remark is a
better tool than the listing here, because it also names the line.

## Answer

`newPoint` allocates. Ask with `-gcflags=-m`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqFUstOwzAQ%2FJVlDyiPPjlwCPQfKvWIOUTBCVYT2ziOiJX23%2FHabQNCCFlJJruzM157J%2Bx53wsleyxeJhRvWGwX2JayGcqGY4GNwgX2ajAV%2FemyOvo4dKWQzC%2FRaWUsMKw7y5Ai1mkOWglpobdmqOwE4wIcUOBMhPW6UYX0hFZIzmQ9yApaLhv7fvgYSsPfkis%2FDUWTL7Iaih3cB9mJ0qRkDbeDkaBXY%2BYfyD1yHjkm%2FzSS%2FHNPIt88srjZ%2F20uskGH%2Bk%2FSWFQrAyMVLrebzZOHzzuIKM8jI3LczHE3jps5F%2FsfW0yvKVFTn3C38%2FqnE3VK2BH%2BfXhp4GVj7jI3q3v9Uooq8Ve1Omhzs7h5nCMIn%2FAi5p6IrUwYqiPDNByCn4hKdVq03Mxjg027fXjc%2BJzSNg4ULjs8v%2Fr1BRdC0MQ%3D)
