# A chain of whole numbers

## Question

May the compiler break the chain by itself when the numbers are whole?

## Hint

Unsigned products go around a circle. Does the order of the steps change where
you arrive?

## Explanation

Whole numbers of 32 bits can be multiplied in any order and any grouping. The
lower 32 bits of the result are always the same. So the compiler needs no
permission. Whether it uses its freedom is another question, and the answer
depends on the compiler, the level and the instructions it may use.

`mix_four` does it by hand.

## Answer

Yes, because the result is the same in every bit.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVUttu2kAQ%2FZXp9gWDA6ydkIjYlfoF7TtGyKwvXWHPIl9SKuDfO%2BPl4iASKfuy8jlndo5nzl7UaV1rg7WYL%2FZCJ2IuXVHEmLdxnoq5UMIVtWkrxR%2FfNaqiTVII6ibR2Iz%2F%2FIgwwskQfkKty22Rwib9B5mpIIZC1w2YDLAt12lVj2E4ibClKt9bNVDq3UBR2wYu0HDnQmEwB3Qi3EcIdC4kvxuCfLUwdxh0Wk3o9JWuAJCu0cixCj5cMwxht9BLOFxqq7RpK2SSgCP775taZfSzX3IWsy8X1vZS9kp6Zns%2Be%2B7Z8wgeIQg74zAK4dGB%2FdV9fMc7n%2FUJp2p5y6kr591yyZXz%2B9zxxtSdQcYfj5EodsSdIbEDpcQoU251QVu%2FpEqoXM48osy2sXETD788eKAghUo%2Bi6P7ic6%2Fp1OcUs%2BXL588ujzLvXehzk0%2F1dtYbQiHMtbIcaAgm6qBSGRlE4ku4JPczNFoLDSmEWYtqi7AO1gsbQ6cUx54gVHDwZuHJ2ggHcZ4visX3pioyEoKOyu2chrwG0%2BXEQ5lc43pKaW2K3kcOLZQZ50J1IUD3yhucDh0wNnT3nPhyYWZS1QQgC%2BPVjd9Gskg8OW5%2FTZGrQaR%2BFtxULmhcC42aAbj3xW9VyBJzKbjPlxyXkhvNn23EF7C8vgfQmZRNQ%3D%3D)
