# A table that is built once

## Question

Many threads need a table. The first one that asks builds it. How do the others find
out that it is finished, without a lock each time?

## Hint

The pointer to the table is like the flag of a message.

## Explanation

The pointer is stored with a release after the table is filled, and loaded with an
acquire. Only a thread that finds no table takes the lock, and it asks again inside.

In C++ a `static` variable inside of a function does the same for you, and in Go
`sync.OnceValue`.

## Answer

With an acquire load of the pointer.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqFVG1v2jAQ%2Fis370vSUApUqiqgSNM2TZMmdR%2Bq7UODkJuYyCKxqeOsIMR%2F352dgOkrkYhzvnvuudcdq0VdS61qNr7fMZmz8bDHSq6KhheCjVmWJKzHat2YjD4%2FS5WVTS5gyq2uZDZL1VFUNVZsUJKq2poms2D5QylgB1JZqB8bbsT9cDCYT2A%2FIR1uZQa1zcdjDzZFvRlYWYl68dDI0k48ltPzWGckz6M4VbtUAf5asYUbUOLJf0781VIbiMi1xMvBBF9TQPd4SJLYqziE81nLTc5RUcIZyBYhoJIkrcwI2xgFxG0f0AvDaDnNUJfn22ehuiRBrrV5JbpC2IU7vh6hw%2BuXmueRxxKVNtuFNrkwC549NtKIuOUplxChDaalKcu1NTHsjjE761JnqwXW2eTTI7MZFquWuYiIYYflaHzk34iSb0QeT%2BDiAkqtV8ALLtUR4QWj45VPLIHXVhtBatBWugevuhK8PoS6f7cybf7QYPsit6cqGY6BhcD3GyUXGyvwO2VfUxb0tu81zHNnEFQz6LEJ8X0B4ei9gRNS%2FxDI6bVNGwUg4ViRIU51pqu1LIU5zj4rhlcjvNFr63cCO8fs3%2BASGA3g%2FHbE9r1WMaMdMbocXr%2BrPe%2F0RydLpdDhTlnzbIVyqFy3pEpWa20sRHi2KVtW%2BOePuu5O9VZl4fnCTx6JYoL4x42roQV%2F0f%2Bp7OWIbpaNyrrywplbR5S1HWE5i%2F6XPI%2BGhGItjN1WiTo1J6W1IunGYEACWlvUDvYHSahVbJf8tnOIF3bFneu3GyDq%2FVuViT%2B8bETkaMUHll03UFljOLA8Ntedbwn028I7M0pjFHtd8vfEpfWe%2FuLph9HNugvDBYgL0eJmvMZXknTBkFGQidQWGgi9A6YnF0vh4fvftHJj5S8OGXq2dI%2BmqcVl0MUXwydM25kMrxGksv3fBqMuVZSyJ6NV0VqAXqashxMSquu6%2F30j7YEvPfvu2B72nqL7crQpIV6GdHz1f9Fyc4yGHZ9TJk6N%2FIf6PRxAN2Apa%2F2f8nEuT3H0yum%2BPYnlcHQ1OJkumqf5%2Fj8Xf5ks)
