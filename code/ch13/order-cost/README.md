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
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqtk81qwzAQhF9lUS9JcBLsQlvcn3tPfYC6GCFtE1H9ONK6uIS8e6XaMSUNOTTBF5sdf7MMO1sWMATlbGDl65Ypyco8Y5rbVctXyEomWMaCa71IH1fKCt1KhIdAkpMzSizWT5Wt7KdTEgI5j7VHzTuUk35eK0swI5dBeummsIVh0Kuxa7QSiiZJ0mVg0Dj%2FVTsv0e9R03vYHVogD3ghi4T6YxFwU4tAl7AYUL1FZRNBOy6PBsUpsT1S6%2B3e4kc8OnA6FdII52LTKo%2FnwgfMAfxYOP%2BAHwSznMEzBbDcIDQ%2BAuJpgo7nCbTmkdmvkgG3EoQzjdLoAxj%2BgVGAENJ%2F7h0ULWC2%2FLWtiNfdmrOjGDD9trEV4wpjc5hY5TdFHLmG%2Bkqx%2BUsB81iWR5Hfsl2214nUsOI6vzshfovPN273T2o%3D)
