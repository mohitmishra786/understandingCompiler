# The same function in C#

## Question

What does the C# compiler make of an `async` method, and who calls it again?

## Hint

Print the methods that the JIT compiler translates. One of them does not exist in
your source.

## Explanation

The C# compiler moves the body of `Area` into a method called `MoveNext` of a type
that it invents. The type has a field for the state and one for `width`. `MoveNext`
starts by comparing the state.

`Area` itself only fills in such an object and calls `MoveNext` for the first time.
If the task is not finished, the object is copied to the heap, and the task
receives it as its continuation. When the number arrives, the task calls
`MoveNext` again. In Rust nobody does this for you: whoever owns the object has to
ask again.

.NET translates to machine code while the program runs, so there is no listing in
a file. `DOTNET_JitDisasm` prints it.

## Answer

A state machine, and the task that it waits for calls it.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNlN9v2jAQx%2F%2BVm7WHsFYBnipBmVRVe5i0SVWptIdlDyY5iFVjR%2F5BQJT%2FfWc7NJA%2BbEYijv258%2Fe%2BOufILFortLJs9vvIRMVm01smudp4vkE2Y6WtuWnYLbPamzKseCvUBpYH63A7L9Tla%2F5SG%2BQVLeQv3L5a2i7UeDyGB2gkLxHaGg2CqxG0d1ZUtKKNrKChN%2BCg%2FHaFJi9UKbm18KSNK9SxUEAjJHzU20aiI7nLqOZeKPcVFO4dLOjRZqN4YsAbv5KijFGJeiZh2QgWiY%2F6hvBOiwqevMsoAHZcehyl%2FU5CGDtuYO2ljAfu3bzfGcg4Lwc4X6J7Ruuly1Labv9UqFPQYB13dH5XtdEbw7fvhXfiOobbg7os64EMz4JR0NDfR72hlFZUriZpvOUicXlyY37N1Sg2tfsHaNB5o7qcX7qYvp406cRGQ39yobKPwtbaQDRa0IGTOT3uYTqZhNnNzajnLkLO%2FgdhyenYIlfyzq2S3HE0IzKaFP0ZkCutJSA38kBUgPPvtmsyrAZstCN2xzBLSvD2%2FxnuhhnEGrIuy1vKktoFPi3gjlwWo2s%2BDFcb3UYTvu1LbMKtyD4XrDWa7qNJ4cHkozgV7PLAUz99pIuvJea%2FjHD4QyjMCqZfezw1KN3%2BkkoSEk3%2FmWCVdgrddDpJn4hSGyylIVZHLUQydvpDv7%2F2KVl6)
