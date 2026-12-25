# Stores that go past the cache

## Question

A price is written with `movnti`, which does not put it into the cache. Then an
ordinary store sets a flag. On x86-64 stores appear in their order. Can another
core still see the flag first?

## Hint

The rule is about the stores that wait in the store buffer for the cache.

## Explanation

A store past the cache collects in a small buffer of its own, and nobody promises
when it is emptied. An ordinary store behind it may be faster. `sfence` waits for
the stores in front of it, so the flag cannot be first. A release store in C is
only a `mov` here and does not help.

`lfence` is for something else. It waits until all instructions in front of it are
done. That is useful before `rdtsc`, which reads the clock of the processor and
would otherwise be executed too early.

## Answer

Yes. Stores that go past the cache are the case in which two stores on x86-64 need a
fence between them.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdU8Fu2zAM%2FRVCu9iJ285pkQZJ01%2FYZbemUD2ZdoTKpCHJSYag%2Fz5Zdhu3GHaYDJgy%2BUg%2B0uRZOHROMzmxfjoLXYp1nglTUN0VNYq1UCITjjur%2Bo9vmpTpSoQHbBpN3mq63j%2Fu6KJ3viw8N1p90Z9Wywl%2BRzcz%2BLlHaK1WCDWjA8%2FQYMP2dwYFlUDsIXgw%2BABThdrjNcxudnRgXYJDKmX0TQIGZvEa%2FGJmGVUWizKE6u%2BHwnSY7ui8IwhHNo10PtiD0LeLZHQeUJsJpkIKCdINBLI9C%2BfZBqLFLz4gVNo6Hxn1%2BDFzREg8tUYr7ZORQ56NlUm2JVpp0WDhYq63SS%2BUYfUKXMVcrWUVfgzbDI57pKg7sn0NBUFlOVSlHZRMY1c6cromLMEw1cMrhpPEx6Rv2efyzXtpg8qi7yyBlLb0TiUfxGKvK23M0GXP2RCahr6eLkErtpBEm4YtfN8E8QAUxHyeDoj%2BeH7Sz8F%2BmlT%2B4vmlr6WApjNetwb7FuTLcQq%2B6O8mQ9ATk23h%2FP%2Bzg%2FkW7iYEP41GvlgliZRNkBpmaRJmcQ46zQYU%2Blxi28%2FPKf3r1MQSw%2FIoblpt0F4WTKg6Xy6CiVs%2FbJ64%2BrGAq7A7W5Xfi7fsHaf6RVzc5qt%2FgJ%2FD8wecoDvj)
