# A register for the frame

## Question

What does it cost if every function keeps the address of its frame in `rbp`?

## Hint

Count the instructions that are added to each call, and think of the register.

## Explanation

With `-fno-omit-frame-pointer` a function starts with `push rbp` and `mov rbp, rsp`, and
restores `rbp` at the end. A profiler can then follow the list of frames, without any table.
The function here does almost nothing but calls, so the cost is as large as it can be.

Go always works like this on x86-64 and Arm64.

## Answer

A register and a few instructions for each call. In most programs it is hard to measure.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9ktuO0zAQhl9lMBJqSpJtu1BWLdknWAEXcIX3wrhOajUZW7ajFYry7oxzqNKVWF95Tr9nvnHHvPJeG%2FTs8Ltj%2BsQO25TVAqtWVIodmGQp86Z1MhrvNcq6PSn46sPppMr8%2FMiRow%2BulQGsct4gdHBrrxsTzsqlsC5FvBxBYwBSP0J%2FjOV3a%2Fh5VuDbBkwJlBKDPt7FrCHwBKKu4YLmJVpS%2BWCcz2F9x7E2WA0lK0lzhNfP24RjxxHo6BJWFooCvv16ekpGXzxOhdYhbI6jazJt9kiq8HHUJmscJFl4xokSqus5EilpGqtrevhKk8lqu99RyNgwYmbZ9x1kBLCQ2y%2BsT9%2FOK9FkptEhK51oVGYNwVNuUf88K%2Bxu9laZ5eKskJc4SyM0RuS6scYF4KxsAmfRE%2F5aNSObABI0HubljZMSzSElRqLe4lBfAwWOZYtyIjTnJ8POB0HawbAC1PXo4GHGH62oMDtsvuSfv8afT%2FSXz8YBV8koLFL4A4cCPow9dFR1gP2mT289nx%2F6qa9B9hqj6hTuN30C7wrYfnqYu7UCtVxx9uLiv6Nfy1ly7Zx45j8cDVsjpZjLEPvv36jq7W6%2FuVl6XOhz%2Fw8k7jLT)
