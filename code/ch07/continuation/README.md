# The rest as an argument

## Question

A function returns a price, and the caller adds the shipping. How can the caller
be finished before the price is known?

## Hint

Give the function something that it can call with the result.

## Explanation

`price_then` receives the rest of the work: a function, and the values that this
function needs. It does not return its result to the caller. It passes the result
on, with a jump.

The frame of the caller can no longer hold the values that are needed later. They
are in a struct. The struct and the function together are the continuation.

In Rust the rest is a closure, and its type names the function to call. So
everything is known at compile time, and nothing of the detour is left.

## Answer

By putting what comes later into a function, and what it needs into a struct.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9k9FugjAUhl%2FlpEsWUEgEk23Ryc2S3Zp4K8ZoqdoECmlLsgR597VlxSJOLkpbTs%2F39z%2BHBgkiBC2ZQIttg2iGFlGA8gM714czQQuEUYBEWXOsF0IeJMVAmYSKU0z25cnTCypJ4aesSRmohxNZc2Y2YQJzmEK0TFmbspTp4CPN8%2F5UYJKJC60qys63HD0CVg5KY5YDSBcz7TNYkJC8xlJFCQlOSm%2FCa%2BZ77teJIPmpk6HWdS4twRWm0y7tBTo98kKYc41BSj2O%2FNCbYaL4np4FA3%2F8m%2B7e4UOW7S3%2FP8VGyojUm6LiwuTeGluD%2Bxs8LoQLNsMKGldZ0J9pH1Tmj2HyvxpXOhWqqXBZVDQn%2FNZ4CJ%2Bjt1h9KivZdSQK1zGEQmYrHL2jNrBxWDdoPI8%2BngTvbHg86GdeC%2Bm29MlV%2BrlJjNgF0HkcmPuqaVHl8M3WDBNPbfsQJrDpRuh9F9Ib1PPP65ctK%2FeFoudkl7KqPgL5kUS5k6KvFIGCm0pw4WKtoWZpQOptUSNbr2bnOvoT%2FCdG8yiazWZ35mnLdu0vUyJcyg%3D%3D)
