# The cheaper of two prices

## Question

Does an `if` always become a jump?

## Hint

Both values are already in registers. What has to be done with them?

## Explanation

A conditional move copies a value or leaves the old one, depending on the
flags. It needs no guess, because the next instruction is the same in both
cases.

`a < b ? a : b`, an `if` with two `return`, and the `min` of the library mean the
same thing, and most compilers treat them alike. Look at all five languages.

## Answer

No. When both values are ready, a conditional move is simpler.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNk9Fu2yAUhl%2FljEmVLcdr7HTt5DTZpEm7mzbttkQVJthFtcHCWKua%2Bt0LOIlxpkTzzQF8OPwf52eHWta2XIoWZQ87xLcoS2aoIqLsSMlQhiiaoVZ2itoJFxroEyMNU4EdkxnYkIdY7LAA8ymmOyWAwD3k8NXEDPIlFj0WWHi7H3lxpgAvIHC7w2HuF11OztjXNfqorBteMTUyIFomt6n5JRs9wKH4Vwpxq7crmtyhftPPhsx0ShtFPu9HLmjVbRnck6qUiuunem1J2ItmRgFG3zECH4s2zeWLMQKyrOYiMBl5eJHAykoXyZczFFGUzj2OxYRDda2egDwI%2BVib%2FxXbYNF0OUwQCnEkUG1AMuCL1OhzMYR4bSOMDRq6uzOxB1a1zAxz6C%2BwqCSZz%2BcnIJ74m4n4UvrSG0KfzTrUhAvnorqRShvhRa0xsivX16XMhOSi4oJhUXSCHl1qr9m2wnK4YDGwHiHsDOuDw%2BzMevWwkO%2Bte%2BGIn%2FtmnpxyaPix1%2BAKuZ0WJQiHswup7CtZDfuCeBEunbQbE6LooM9m5SdZ%2BZCVj1mOq7ZpPr5JrWFtir69uUE%2BDD6szNLV1TAa106owrE21g0RnAYY%2FVVSlNAoThlG4eF%2FPwz64x2aBn36rYziSphN8tnlnvVIWSXp7dQjnkM%2BTxzyykvfIuzFWcJzsUn4x8aeh%2Fe9%2BfZfD%2FF1ntwlJ96FP6xipGU%2FSKshLmTNdVwoUrO4MSYxL8tK3%2FTvH4q4RA%3D%3D)
