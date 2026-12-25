# One function through the tiers of .NET

## Question

Why does the same function become ten times faster after some thousand calls?

## Hint

Print each version of `Full` that .NET makes. Look for the division.

## Explanation

.NET translates a method at its first call, quickly and without optimization. This version divides
by a number that it loads from memory. A method that is called often is translated again. By then
the program has started, the `readonly` field has its final value, and the compiler treats it as a
constant. Dividing by a constant needs only a multiplication and shifts.

`PerBox` is read from the command line, so no compiler that works before the start can do this.

## Answer

The function is translated again, with knowledge that exists only while the program runs.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNVO9v0zAQ%2FVdOER%2BSrWTJPkG7CbHBYBIb0zqJD8uEvOSaWHPOwXZaStX%2FnXOS0R8TgrRVnbvnu%2Bf3bK8Ci9ZKTTYY368CWQTjdBQoQWUrSgzGQW4rYZpgFFjdmtxHjo7gs15ALWgJj%2FonWsgFwSPCTCqFBSykq4AAy9K%2Bg7sKwcpfCHoGwsNBWngivSBYVEjgON8YXRpRg3XCODvKiDsIKoC047IzbTDOqLWSSpgurcN6svsaf5CiJG2dzO1%2B6rYlJ2uMz3XdSIVmimYuc3yBu6sMioIDnMiImXAxyJWwFs78GjNaZQT8DCmP1qSWIMnBDRoGwal%2FiW%2BEsRh%2BpLk0mmrkyCd03J71Kr5IwvemtGF0nz5EXStf8%2F4KXaWLy7pR4Wb4tXHel%2FhaX5KSxNyihx0OvvVFq1ToB17uqE8PTP1j0LWm9wKOBp6TPr1%2B7s5q33Yw27lBgqXEXFNhgbUHTcgGKzXift5CpfMn76aP2XiHUKHbR4Vw5iEdqQ7zkpXSLHznNms2dbpZCJdXXqc79ooTdRNGkw3el7JtzeBkK%2BrJdV1kl%2BC%2Fk74hDw8Pow2wY8jTD08HubZrd1yQd9v%2FMZlB2DE5hXSvwzl7pRXG34x06I3emTgYEfpOr%2Fu1R3AAKb5lXzaNLwz%2BaJHyJUf7teyZNSg917KAKyEpfKnu4ALP%2FptgXWVOpqxaPz7xL8n3pP89Rw98dGuZq90V9x16t3unJ%2F%2BS5FUWrDroKE3H18l6aLTy%2B%2BvN%2BOJ4DbwLUeRVFuwX609oPFWITXicJNv59R%2BV%2BMt3VT6c9s2lFhTaEbo0TfoLLedbJVeGsbo%2FZgwJ1g%2F8%2BQ3QIphW)
