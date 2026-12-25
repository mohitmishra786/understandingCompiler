# Numbers that pass through

## Question

One table of 256 by 256 numbers is multiplied by another one. That takes 16,777,216
products. How often does a number have to be loaded from memory?

## Hint

Each number is needed 256 times. Who could keep it, or pass it on?

## Explanation

A processor that makes one product at a time loads two numbers for each. An array of
256 by 256 small units does it in another way. Each unit multiplies the two numbers
that arrive, adds the product to its sum, and hands both numbers to its neighbors. A
number enters the array once and is used by a whole row or column of units.

Row `i` starts `i` steps later than the first one, so that the right numbers meet.
The last product is made after `3n - 2` steps. The example imitates such an array
with loops and counts the steps.

## Answer

Two times for each product if you do it one by one, which is 33,554,432 loads. An
array of units needs each number once, which is 131,072 loads.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq1VMuO2jAU%2FZUjL0Y8EgaoOpVIaVddViO13QELxxhwmtgodoZBiH%2FvtZ2ZBGlGlSo1oPhxzz33cexcmJXWKqMtW6wuTG3ZYpawkut9w%2FeSLZhgCbOmqYVfSN1UuOD7489fWGL%2B8QHXbK2Vdqia0qljeR4IonLwWyOeoLfKkziKOOohea7JWjfCodHKEbE3PCc4J7BNlRE57kdwJwOKm8vawhkcubUwOgHXW3APxOjeE3GnBPp8zconuonvNloAhfiBsZ9u1SYWh9qc4kSYsqn0cK0vaw16%2FJ7SVm0ltYBQ%2BLLEFHd3Yf4Z2k%2Bjz6ulXZIxixy1dE2tX2i%2Bolp55xE5j1vwBgtMCX31aVMTvnFxiFU5%2FltaPGNXmwrKWZRyR1lLtT%2Fkpg5dOUejO0hqlATPzZOc9Lv0ZNSWWiWPf5Wr7Ybr6t9RkEFoAtWvkWKW0dSXSmOaDiPqBll0yKJFFoTEpcP6p1mpzarYTJ4JXlBX4tr7%2Bb3Fi2SUp88qgSOTGmZvk5yJREWSwBD3XknyQOIZigTFeyT%2BcI2XvcRGHX%2FP5drpJCgsh1MVaUQxfAscz0tamR31gGS2QSLd6mwn%2BBEOgw1yeU1slOofb9XbOnltwvmDGo%2Ffk8jLEkHFDajXEUINeldseJkm8P9r1l0OF6ji%2BnRQpcTAEe2HcL5TzHvM4QhSQa0aFDX7H8kLOgPxcoUKeure3kcXLxx98YSpjpR53X0VmdjPHuZkMkcXP5csfZwjtW67FLNP7Lqh3x8Ww5MR)
