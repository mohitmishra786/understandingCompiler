# A divider that cuts off a bit

## Question

If a divisor is known only when the program runs, but is used many times, one
can compute its multiplier once. `make_divider` does this, and 100 / 7 comes
out as 1. Where does it lose the rest?

## Hint

How many bits does m have? How many does the struct store?

## Explanation

`bits` is chosen so that 2^bits is at least the divisor and less than twice as
large. So m = 2^(32 + bits) / divisor lies between 2^32 and 2^33. It always
has 33 bits. The cast to `uint32_t` cuts off the highest one, and each
quotient is too small. For 7 the multiplier 4908534053 becomes 613566757.

Nothing is wrong with the idea. The missing bit is always 1, so it need not be
stored. Its share of the product is x itself. `divide_fixed` adds it back, in
the form that does not leave 32 bits, as in the example `div-by-7`.

The shift is large enough for every divisor. The excess is less than the
divisor, so it is less than 2^bits, and `x * excess` is less than
2^(32 + bits) for each x of 32 bits.

A divisor of 1 needs more care, because `__builtin_clz(0)` has no defined
result. The last exercise of the chapter deals with it.

## Answer

In the cast. The multiplier needs 33 bits.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVU01zmzAQ%2FSs76kW4BA%2FQSTLG9jHXXHqLG4ZIMmgKkquPxinj%2F94VYJOPmU4DB7Ti6e2%2BfdqeWGGt1MqS1UNPJCerNCZtpWpf1YKsCCMxsdobFoIvUrHWcwFr67hULmm2O7VT1hnPHHD5W3JhoAeP%2F%2FKsdND51slDK4UpAPfANnLvCjgV4dhyAXfaDMesNhb2RneQgdOQPeZpAt8bAb%2B8dlIoZ6EyAp6NVnUCi%2BWHnF31U5RTQC%2FpJ%2Bpop%2FqdAnxCDU8S2TaQZ3AFZfnkJZaoStb%2BoRMc99OoACwvexzA282ZaUgdiEKK629BIVJRSs9xlMJ6DRTJvw6JoggXr3lheQ6LkemdEI58%2FUVB1MUDzWkCG%2BG8UcAxPIUWvlHKxaz8GH8gnrswscxZXtV%2FhAXwZPYNtltsVRQ%2BPBntm3Jjf4JDjawbYR3oPTgM83xssETH2ufqxUIKleIhVhovgNNG8NHCd8WXe3kU%2FD8lXFCHyrhgwSe0vO0lpUc0JtAEb4Jv4xqxdFI8XohBNk4D091BtsLME0NYnV5n%2BEsf3DhK5OoerxcOyYalN%2BQUn3EsTFaWp7f%2FAP%2FA9y%2BMwSnX)
