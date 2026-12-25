# The same table, made of types

## Question

Before `constexpr` there were only templates. How do you search for a divisor
with them?

## Hint

A template may use itself with a smaller number. Something has to stop it.

## Explanation

`has_divisor<91, 15>` asks whether 91 can be divided by 15, or by anything that
`has_divisor<91, 14>` finds. Each question is a new type for the compiler. The
version for a divisor of 1 answers "no" and ends the search.

For 256 numbers these are up to 3,840 types. The compiler has to make each one,
give it a name and keep it in memory until the end. A `constexpr` function
changes a variable instead.

Both files produce the same table and the same function. Measure their builds
with `sh build.sh`.

## Answer

With a chain of types, one for each number and each possible divisor. It works,
and it costs far more build time than a loop.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq1U01v2kAQ%2FSvTrRrZgZDYVaLKgC%2Blh15AansqRmixx2RVMya765CK8N87awecREloD13L9n68fft25s1WGDRGlWRENN0KlYko6IpC0rKSSxSRSDsd0RWmrHTqhu8VpUWVIQyk1vJ3nFA7U1lVKNvM5ZRhDt%2B%2F%2FvzCI%2B4qwnoE4eVVO%2FNtMvkBwSWcn4K9RiikXqKxQNVqgRo216VBMDeV1AjKwAKLctOwnJ4zCVKm8oQSsrhaF9KyBEUWxl1wv1EMxuoqtXAtzTxTt8qUGrYJATdjpVUppHxvi3drDYuyLOBWFhXCsIG45o1gAGM4OeHPBxjBcAgXPtzfP6Yc8HkjOIMgjqKaoJ%2FQrv%2BCrJf0uM1B%2FFeqIJeFeYW81%2Bsxf0LtTmOzKKpTNHAk3TpsMehy49VLvAmXqOcGbyqkFB1LF8ZMFPsJPejRaCtNsPXGEEPgwvDumXaXwP29fd7stO2cvFaJrGwJa61WaPgSBwEr%2BQvnL6uopXq%2Bz1x4Z5EVJOJzIppo1Ezzssi8ioxaEmZAPmz3WpuDpsTpcjSzPrAcNnBartaqQN3aXCyDq5BXyrVt7C%2FOJiGcsbghez68ELvuAzB15RB%2BDD69iZ7t8eG%2F1s%2BRWjnY%2FGh265hauSjQa5P4CrYO1Nbly4FyLg3PuZQ4R2Gff4Max71Ox9%2F707V635RmjGM3Y79dOXBkDUcGp%2FwOhkDcZ5YW6ZrKwXNZypqierr47KC989307ok1a9Axzz0OyxueItz8f0%2FN%2BPkDrvDARw%3D%3D)
