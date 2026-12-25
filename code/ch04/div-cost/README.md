# What a division costs

## Question

`x / divisor` and `x / 10` give the same number if the divisor is 10. How much
longer does the first one take?

## Hint

Write down how you divide on paper. Which step can begin before the one in
front of it has ended?

## Explanation

A division on paper finds one digit after the other, and each digit needs the
rest that the one before has left. A processor does it in the same way, with a
few bits in each step. The steps form a chain, so a division takes many
cycles. A multiplication adds up many numbers that are all known at the start.

If the divisor is a constant, the compiler replaces the division by a
multiplication and a shift. The loops here are chains: each round needs the
result of the round before. So the time of a round is the time of the
division plus one cycle for the addition.

## Answer

Between 2.4 and 3 times on the three processors that we measured. The results of the measurement are in the folder `results` of
the chapter, with the name of each processor.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqtUctOwzAQ%2FJXVcmmbtIlTBChtuXHmAwiKUttNLIV15QcKivrvOA0pQkgVB8YH73hHo7GmRyutVZos5i89KoE5i7GtqPZVLTFHjjFa7Q0fyI0i3nohYWudUORWzWNBBSULeKp4A0Z7EkBSCguukWCk9a0DfRjZebuXB23kChZJQT5YrLPSAW8qReX%2BY3Z56WK4zEK9K6tNDK2merSx84L6giAg2MHsvFGwg3QTru2XKMxRNB9lA7og6CCZDCGC23SC34w6I503BF2gp%2BFvvzKWLP0R879CsfQPeUIZXL8dVSvNd2HIa3aXhZU%2BurFJXD5nsAwd7Ti7x1M86fhQbLZmD1fEr%2BF8ArqupZg%3D)
