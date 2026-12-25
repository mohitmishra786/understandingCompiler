# A constant with one bit too many

## Question

For `x / 10` one multiplication and one shift are enough. For `x / 7` some
compilers write a subtraction, an addition and two shifts more. What is
different about 7?

## Hint

Use the rule `x * excess < 2^s` to find the shift for 7 and numbers of 32
bits. How many bits does the multiplier have?

## Explanation

The first shift that works is 35, with the multiplier 4908534053. This is more
than 2^32, so it has 33 bits. A product with a 32-bit number can have 65 bits,
and a register has 64.

Split the multiplier into 2^32 and 613566757. The product is then
`x * 2^32 + x * 613566757`. After a shift by 32 this is `x + part`, where
`part` is the upper half of the second product. Still to do is a shift by 3.

`x + part` can have 33 bits, one too many for a 32-bit register. But the
first step of the shift is a division by 2, and `(x + part) / 2` is the middle
between the two numbers. `(x - part) / 2 + part` is the same middle, and no
step of this form is too large. A shift by 2 finishes the work.

A compiler with 64-bit registers has other ways around the missing bit. Compare
the listings.

## Answer

The multiplier needs 33 bits.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9VE1zmzAQ%2FStb9QIhJAbbUJPYl870mHbaY5TxKFhgTUAikpg4H%2F7vFQITcJxwAGl3tfv2vRWvSFGlmOAKJbeviG1QEpyjgvC8JjlFCUrROVKilmmz%2Bc54WtQbCtdKbxjXF9sV5pjXZjkN1xqeKH1QTr%2FdkGflYv6KOZhHUl1Lbo1wCfEV5vuPh9f3z%2Bst4ZvPkvTmikgNS%2BjjXMcuo5lZ2hJnEAXTeRTF8xhWK5iG7tUIh%2BPYMN9mcg2iELxubcLDFp5pPhVlxQoq3wlCaR5EoXGJSrfMIf93CL7hZJkGMdrf7c%2FbyHBMpeedJjNt2bRcalpWBdEtxUnS93uzAqWJZimM7U9bUVBnbNt9IH1n%2Brs5ME53mhobRj8xOs5mNUir6ijjSSVt6et4ZYl0vySsYSGcBj8%2BIc3zwsmAtumINlkrPeLtlot1afwFvcO8qu9h1FDGuy6kssASqI324K%2BaL3QdHIbwC8wyCCaTyRHgAcjZCGQuhhArkj4YO5SE8YZxVlbCjCtGWakxaiyXl7lIuGC8YJxintU87W6PhdYS73bfBjXWR%2FenE9OebOo4bhuWCQmPkCy7s87EvTL76%2F42RM3WW8JiEU%2FbE1izrCsenz268G1pIt7e3k1e1Bm7cKwrwlnqmG4u%2FlXS1HEeXbf1NaDaV590Fi5miygOF3ObpgdySNcmw0hvKRRE5lRp4HV5TyVGbp%2BuKfanqVVwEyserO9T9fIiCKOxegPt5iPtXlg%2BFI%2FurFj9HBn3cJAGU3Tyj3Yaz8skiIOjYYK%2FtKBE0V%2FENOxnomTazyQpqV%2BZwTAj3SC%2B2%2F8HTKrU8g%3D%3D)
