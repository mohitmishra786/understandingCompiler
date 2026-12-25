# A loop over structs

## Question

A loop visits an array of structs of 16 bytes and uses two of the three
fields. By how much does the address grow in each round?

## Hint

Write down the offsets of the fields. Which of them appear in the brackets?

## Explanation

`id` is at offset 0, `cents` at 8 and `paid` at 12. The struct has 16 bytes,
so the address moves by 16 in each round. The loop reads at 8 and 12 and never
at 0.

The step of a loop tells the size of the element, and the offsets tell the
fields. This is how you recognize a struct in a listing without its source.

16 is not a factor that fits into brackets. `cents_of` first multiplies the
index by 16 with a shift, and then uses an ordinary address with the offset 8.

In Rust the filter and the map of the iterator are the same test and the same
load. `#[repr(C)]` keeps the fields in the order of the source. Without it
Rust may choose another order.

## Answer

By 16, the size of the struct.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqFUu1unDAQfJWNI0WQ49BBqrRyc%2F2TB8gDAELEmJMlsC1%2FKFUv9%2B71B1y4i5oiIVjvenZmZ49IU62Z4Brh6ohYj3CRobHjB9sdKMKIoAxpYRXxgTbKEgNC9VTBsebgnlHwA7D%2BZ4wYN0AoN3oVyy6kT%2B6teSgXkvI2lCXEtTZwAXwfPjqL0ERYbtKar9tpO8EednOPQShIIo1w6j5P8Zr73WzSWBXYDJDcRPSKNbkntsr6xyNv9vBRsxajqLGK%2Bxovx6s5y23F8H8p7EPGDPW5j4N1Eydikmx0qbMriByKx9KlhDTRLrR9KWGrTb8nxXd0ypY64t0rH4ofXxQ3S3l5Ybay2qz9vq0UlSp5TpuaS%2Fu6aHtZ%2B896DOzxWxajIMMdPJTzgZ%2FxEoeRDXxtfxwAhrsqgDYpbH95uPN2URPKYfEkZ4aqJM0HNvqfd%2FEOIhgJe%2Bd9Ojvlr%2BRTJ%2Bd86AWd9shp7vxL0pnNbcVFO7kJjHTWaLnuBgr0t4PnUKPnGsEF51bpRGK4j3YH2llcNwxWsz%2F0WsNKrjMAYz0yQjEelJha1b21slMuJWeQ9N%2FUrjmx3q2dpxNG44YYyHxq7w9z1n%2BxW6oodrvd1b74LWlOfwFt3FmK)
