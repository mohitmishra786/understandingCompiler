# How far away is a number?

## Question

How long does a load take?

## Hint

Make each load wait for the one before, and change the amount of memory that is
in use.

## Explanation

Each stop holds the address of the next one, in random order. The processor
cannot start a load before the last one has delivered its address, and it cannot
guess where the walk goes. So the time for a step is the time for a load.

A core has small memories close to it and larger ones further away. As long as
all stops fit into the closest one, a step takes a few cycles. Each time they
outgrow one of these memories, the time rises.

## Answer

It depends on where the number is: from about a nanosecond to more than a
hundred.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlUUtugzAQvcrTrBIESqEtqUDJFXqAkIXruIBKbeQZ1FaIu9cIqnQRddPxxu9naZ5HYsPcOstUnEZqL1SkMXXK1oOqDRWkKSZ2g9czYPGDFrC4HmNlEUaH6MxchciaTylXtVEe3rCcHvNziV0EdpBGCdRibhQjf8DLlxhGtKvsFJI33vxQ3dvmBs8xOmfrgEzP25D9R7qy606vzmNTLiyOuFuvSbJd9HkYB3By%2FLWrNzJ4Cw5wqmyoTbv3vu2Mv1ZLuk7zLEiul6VzSp4zJCyXg073NMU%2FPj1%2FQXafPv1hPofzDa4Ckok%3D)
