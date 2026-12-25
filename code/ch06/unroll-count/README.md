# Four elements in each round

## Question

A round has instructions that do the work and instructions that only count. How
many of the second kind disappear if each round does four elements?

## Hint

The counter, the comparison and the jump are needed once for each round.

## Explanation

The plain loop adds one element and then counts, compares and jumps. The
unrolled one does this once for four elements. The additions themselves do not
become fewer.

A second loop does the elements that are left when the number is not a multiple
of four. Forgetting it is the most common mistake.

## Answer

Three out of four.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlklFugzAMhq9i%2BakMkEaotoqWM%2BwApZrSEFAkliCS9mGIu8%2BBIlBbaZrmPDi2P0d%2FEvdopbXKaIvZsUdVYpZE2HBdX3gtMUOBEVpz6YQPrkaVwMtyUzWGO3jhEQhqdXCLz3exiKAxugYdFLovNJBVpoPNmFSQw%2Bue3AE0uTAMJsIbP6oTlc%2FehSDI7Qs9FLrQs4TPikT9Q8dKwkqYlxPCFg75qAnCHLYB9L8IWxUpmdyAaTtC4%2FYBZAvIFpA9gukCpguYzuBwd4E%2FvCd9rjBfrWpktwwAijp5Y1QyrZsmA%2BMPBnGlTew6KeOrFM506ltCbF2Zi%2BQdh2juFX54WJrsnh%2Bw6vWhbdqnx51o%2FQCdVsCz)
