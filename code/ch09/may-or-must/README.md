# May it, or must it?

## Question

A function is `constexpr`. Is it computed by the compiler?

## Hint

Look at the listings at `-O0`.

## Explanation

`constexpr` on a function says that the compiler can run it. It has to do so
only where the language needs a constant: for a `constexpr` variable, the size
of an array, a `static_assert`. In other places it is an ordinary function, and
the optimizer decides.

With an argument that is known only when the program runs, nothing can be
computed in advance.

## Answer

Only where a constant is required. Elsewhere it depends on the optimization.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UmFrwjAQ%2FSuPg4G1FW1kQ5R%2B2g%2FYD1jHCOnNBjQpSQqK%2BN%2BXGt1kW5d8ySXv3r17lxN59l5b42n9eiLd0LosaCfNtpdbpjWpPKeCvO2duoQRGfjQOWgT0Mijf9dmMpz31oQ2w3yaTigRLEpRwNgAiR3LDkeWDtN5bU61QVz6A5OEriqILF0Oy3HonYFYbdLdNV4ukN8y8mudOVYZHiAi8lyb2vAhcITW9FzTReReHifZV8kr0035Y7YZJLfsGKFlKLvv9I7dkIWGlW74IniEuvfhjvu3Oaj%2BrKQDWumjM1Ct1SqV%2BKFutB8lTbT0zvOx3tJr4okzvLX2PWnalk8ivtgupB9As5cFZj40VRy7WNC5GAeKP4Fq%2BDpiWa7%2BpX2L%2BxNNjciN)
