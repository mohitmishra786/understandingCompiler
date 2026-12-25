# The same instructions, one chain or four

## Question

Both loops execute the same instructions, the same number of times. Why is one
of them several times as fast?

## Hint

Draw an arrow from each multiplication to the one that needs its result.

## Explanation

In `one_chain` each multiplication needs the one before it. In `four_chains`
there are four products that do not know about each other. The processor starts
the next one while the others are still under way.

`show.c` shows why a compiler does not do this for you: the two orders can give
very different results. `bench.c` measures from 1 to 16 chains.

## Answer

One loop is a single line of work in which everybody waits. The other one has
four lines side by side.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqtksFvwiAUxv%2BVL5y0trrqsi26XnfdZTdrFqRYSRAaoIub8X%2Ffw2rsYWZZMjh88D3eI%2Fx4B%2Bal98oaz%2BbLA1MVm%2Bcp09zULa8lmzPBUuZt60TcTBK80BqNs1UrgodXlcT686RjGCgPjl2rg2q0hN3gfoxkUpqNtjxgQ7nvYsuV8QNBV5Jz8pN9Cm1NDTMszaE0oNFFOArkKdadiE6qKIvzMeswOOUqcu8WJM8wUUYF7oc4V4uDIymwX6rV4uqtzx5GyPu%2BuPrTvl9d%2FdnFP3biZGidibfEqrECKjpB0dIQt7ethOc7CXp8cAQvMqcNAgW0tQ29sg2wRl7o9smR3YH7C7f%2FQcRvIOI3EPHfEXVYqLGE3TVKS3dtPibq%2FGFKIduEritZ9jpFtjE2C07K7EOKYJ36ksh8qAqRP7JjeskVsXGns%2Fzp5wJeN%2F38aLXGWa2z%2BAG%2BV3FF8xspD%2BeZ)
