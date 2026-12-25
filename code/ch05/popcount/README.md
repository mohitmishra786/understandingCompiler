# One instruction that counts

## Question

x86-64 has an instruction that counts ones, `popcnt`. Why does a compiler often
not use it for a function that asks for exactly this?

## Hint

Which processors have to run your program? When was the instruction added?

## Explanation

The first processors with x86-64 did not have `popcnt`. A program that contains
it stops there with an illegal instruction. Without further options a compiler
writes code for all of them, so it must not use it. It calls a function of its
library or writes out the additions of neighbors.

`-mpopcnt`, or `-march=x86-64-v2` and higher, is your permission. Then the
builtin becomes one instruction. The loop that clears the lowest one again and
again has the same meaning, and compilers know this pattern.

Go 1.26.12 solves the problem in another way: its program asks once at the start
whether the processor has the instruction, and each use tests the answer.

`bench.c` compares the three versions on random numbers.

## Answer

Because the program has to run on every x86-64 processor, unless you say
otherwise.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNU2tvmzAU%2FSu3nlTh0qQ8knQjTTSp0r522j6WKiLUEKtgIzAqapT%2FvmubNNBG1YwE9n1xrs%2B5e9KwpuFSNCR63BP%2BTCL%2FmhSJyNskZyQiKbkmjWzrVB%2B%2BcZEW7TODu0Y9c6Gmu3UsYoE7kII1Tou7MNgo6Ggs9rEAXDVTbS1gs9m2vFBcbCpZpbIVyunoMhaHYYFNIWV1toqOMFmwAm9pba87XjBwOrhAG4U%2BUq8OLlf4moC%2FPBlNuuv2lsMInfF9QiMYz3dbWZ9vrAP7DwSwXoMPl%2BB1837R5SkG%2FdoV9ouC26cEY%2Fs45Rg0o9SEeb%2FssxzhdhAXxcArHeHbx5Se9XeL7KWyrPCi6hPDJM39RYAuWSlLPZk8BDBBUlepf0sO18e4VCshCP3vn4NLzSPe1Cnr6ZgXjBXkuuc1tOUK5XM6p1ZURlKsUwz7i8l9TOCdkLSqHAyKoi%2BEZvyfNHb%2BHs5fw7gz1w28QW%2FhqLe6bdSouUchNyX6C%2FYUi6rdwqiRTNg%2BUFFdBG0YUJis9fco3m5qYG%2FMNNEvkNe%2B73neB%2BwDmLMRzFwOQVZJ%2BoJ2KBMujN6x4VqBg3sVk6zEl92WidrdIEuNNlAdenOTy0hILgouWCyyVqR28juwlFBD1l7n93zo%2FOkDxtzrzsLA6Wg%2FZyZbg3CozeggWvV1HF%2F%2FT2WyBq6t3hK%2Fd6CbxoUH17U5Ogvn8MpfLGbzYI5zgyMQ%2FvBmQRBa%2F2uCiHQJe9Qla9YYU7e02wvzA7Ndr1c4y33pPtld6a4c478EiyxWB%2FvhWX8DVJcx8e%2FZVSJ46uCNTv9WNTdyHCabl%2Fb%2B1s5CODGRLzH5ive88IPFmPcB6%2FMR6288H9LOOkPzUYPofRfhQIE9az9xBu7%2FY4LePP%2FW%2FyBD%2BMMKljTsV4L3NclkydUkq5OSTSpUDo6DRvx0%2BAf8Mwx6)
