# The compiler loses patience

## Question

What happens if a computation in the compiler never ends?

## Hint

Nobody can decide that in general. What can one do instead?

## Explanation

The compiler counts. GCC stops a loop after 262,144 rounds, Clang after about a
million steps, Zig 0.17.1 after 1000 jumps backwards. rustc reports a long
computation as an error that you can switch off. All limits can be raised.

## Answer

It stops at a limit and says where.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkk1vgzAMhv%2BKlcMEAiSgUzfRMWmH7bZdp2mtKkpTFokmKCTr2or%2FvnyACqWd5osd%2BzWyH3xENa5rwmiNks8jImuURD4qM1rIrMAoQbnnIR%2FVTPLcPJVS4J%2BKQ8loATmTVDgmpO6cHucUlJm3YCIrIYVwZpMbxsEqickq9wBUOc9zrUKb7fJSVb2BqG3lWEhObU2lmjk9G2ODd%2Bqbdpgo1ObORqJtRvdnqlaoFszZtiIl5icMqIimsaqwSlg8CIJarFMFJA5R47eqXLOKJ9H9demiE8cDslzWYoQWNrSdkCYgp7cuBI%2FaQ4cWC3C2UlgYPuiQuGotJ%2FTBLKNVuy%2B1iwXcNV6Fq43oZJdorDNiA7uSK7DDvTy%2Fm6n6GJctxJPq9ent46Js%2BSdvHumfMsAYBDnPBA7EvsJpSVY9lpMBywMp%2BihHEHsEvzNud%2BtG7A5UF8h50pJ0DEoXEh1pVO5%2FD1WdH%2BOiBaPOdMRF8xiI9JlehXyZ3CGM7qIBOA1q0fwCZDEoag%3D%3D)
