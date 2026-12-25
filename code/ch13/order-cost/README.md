# What does an order cost?

## Question

The same store with three memory orders. Which one is expensive, and where?

## Hint

Compare the listings for x86-64 first.

## Explanation

On x86-64 a relaxed and a release store are the same `mov`. The store with
`memory_order_seq_cst` is an `xchg`, which waits until all earlier stores have
reached the cache. All three loads are the same `mov`.

On Arm64 release and `seq_cst` are both `stlr`, and acquire and `seq_cst` are both
`ldar`.

## Answer

The store with `memory_order_seq_cst` on x86-64.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqtkt1Kw0AQhV9lGW9aSYVEUIk%2Fr%2BADGAnL7BAXNjvp%2Fkgk9N3NmqRiLb3QkpsNc%2Fg%2BOJwBPHmv2XooXwbQCso8AyNtE2VDUAJCBp6jw%2FRzoS2aqEg8%2BKBk4Fbj1dtTZSv7zloJH9hR7cjIntRqutfaBnEZOBPp0a%2FFIObDlKa%2BMxp1WKVIn4mWWnYfNTtFbkGt78XuUEHS05kUCfVL4Wlbow%2FnUMyoSVHZRDAs1dGiZEhsRyE6uyi%2BwnuDDKdK2sMlbqN29F%2F4jDmAHyvnD%2FAfxYw7Q247bch9bxGwyW%2BK8cRdmEYKm%2BdCbMb5PWJ%2BC7tsyWHabHGd350Iv47fJ9vbEA8%3D)
