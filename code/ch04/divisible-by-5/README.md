# Does 5 fit?

## Question

`x % 5 == 0` needs neither the quotient nor the remainder. How can one
multiplication answer it?

## Hint

Multiplication on a circle of 2^32 numbers mixes them up without losing one.
Where do the multiples of 5 go when you multiply by 3435973837?

## Explanation

5 * 3435973837 = 17179869185 = 4 * 2^32 + 1. On the circle of 32 bits only the
1 remains. So a multiplication by 3435973837 undoes a multiplication by 5, and
`5 * q` becomes q. The largest q is (2^32 - 1) / 5 = 858993459. The multiples
of 5 land on the numbers from 0 to 858993459.

No two numbers land on the same place, because the multiplication can be
undone. So the places up to 858993459 are taken, and every other number lands
above them. One unsigned comparison tells the two groups apart.

This works for each odd divisor, since each of them has a partner like this.

## Answer

Multiply by 3435973837, cut to 32 bits, and compare with 858993459.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UtuOmzAQ%2FZWpq5Vgm2S5hCSwS14q9bWV%2BriOECGGtRbGCNsVVZR%2Fr42TNtlK8QuaOXM5Zw5HIpmUXKAk2euR8APJwhlpS2x02TCSkYrMiBR6qGzwmWPV6gODF6kOeyHaxduW4k2Wo5qSFC0ONVeyqPkv5mmDxFGhYPQpHimCeQNTekAY4QESyHMInime%2Fu8t9r%2BLtxIP92c8QryMk3Qdb%2BK1hpccNskmTeNlkmo31iipRNfzlg3%2F1JKqCVeRgUSv3BnI%2FHsEcyMlr8I1Oe1OM1cZ3dxl0FLdnOYVRdEZvGU7ir3eAxsVM8Qo%2BUoJ1HglZ5DemIGOIx%2FmW5i0nsWMCy6LTreK9y0rRO0l%2Fh3qQxgGQfCB%2BxXj%2BIZxI6759mX1bvLQlRztxXnXi0EZtnWnKLGZp6dGZCg4thwZxVpjNWn4Zt0cwXnh%2F6VP1cWJB%2Bfl2cqpz27x%2FEuZVJBNBVTVYjDWmciN85ZRukxX6yhN%2FGcDbMEkAvdMPJ%2B7EVTx%2BoqLD59y8Ka5drF%2FKaKqL5FXnpG0%2BNkPZoOp9R12ch%2FXdG7%2BAkvf%2FooWmnDb%2BMP2tehRIt4puWdH04bR6tYOa8bu9Ad9GBrm)
