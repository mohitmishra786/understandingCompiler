# One check in place of many

## Question

`matches` counts the positions at which two slices are equal. Go and Rust must
not read outside of a slice. How many comparisons does one round need for
this, and how can they leave the loop?

## Hint

`range a` gives only positions that exist in `a`. What does the compiler know
about `b`?

## Explanation

The loop runs over the positions of `a`, so `a[i]` needs no check. `b` may be
shorter. If it is, the program has to stop at the first position that `b` does
not have. The direct way compares `i` with the length of `b` in each round, and
Go 1.26 does this.

rustc asks once, in front of the loop. This is allowed, because the rounds
before the missing position only load and count, and nobody can see that they
did not happen. The message names the same position as before.

In Go you can do it yourself. `b = b[:len(a)]` asks the question in front of
the loop. If `b` is too short the program stops there. Behind this line the
new `b` is exactly as long as `a`, and the compiler can prove that each `i` is
valid. The comparison in the loop is gone.

The two versions are not quite the same. A slice can have room behind its end,
its capacity. `b[:len(a)]` may use this room, so for a `b` with enough
capacity it does not stop at all. The test shows this case. In Rust
`&b[..a.len()]` checks the length.

## Answer

One comparison per round for `b`, and none for `a`. rustc moves it in front of
the loop by itself. In Go, cut `b` to the length of `a` first.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq9VduO0zAQ%2FZVZI1YJTbu9CB4C5YUPAAnemmrlpE5rbWJHtsNtyb8zYyfbdNtd4IVUreO5z5lL75kV1kqtLEs390zuWLpIWMXVvuV7wVK21yxhVremoFvDizukQ82lyvAj60YbBxkra5cxotzc7HWqtFSVVCJTZasKlHbFQdiIJ5DDZiuVWy1jwAPuUcVZXgtI1zCnS6kNSLoZjEEADyKZkyXwjdzCeg05nT05aE8m4dbR4X%2BMcK1RQMxMdX8I7KMqxFPB5UAO00qoiMfb%2Fxeuj8863dio0C1GQ4TzIBM4JUWk0ogd5FpXcXC7E6UwQR8pMEhgzKLQX4VB6tUalKygi2JS8A69r%2FgY3DguKn%2FUWycElMfjLZ7vYDmnl8lkSJnMJPCNYwooVPM7EfXRJqDi5AJlHhSfghZNIqJJwHUNXjGSL1eoOby%2FjgdRrAOyqAxIPVrIHAU01KEvwsOBSuOW9fD4BH79OmuZI%2FPBeMOVLCKciNnnxmBIkQr5x%2FFjLwrewxyur%2BEqCqXurYeqblI1XdB3G5PMiQT5P5OKH8eQMQ72QBNqK1kIOHALTntL4A4CGqP3htcZix835M0NfEGBnSyxdwQ6S7HLSN1oXUMuDlLtQDoLQu0wDryQB6n2CNAPaK1A5owM%2BfbEIvYVvl8kgGVedckZhaQRk6uLSCwRgwvoBwZWYDWkPiRO6Y1j5QGCPlXvjCr0iQpUKVTQd56HHFx4ha4bWQlz3IpsXy2Wb%2BbI040L%2B5Kxbtslgb08WZqmtW68Nkt1bKgUrjdytaQGHl5jmL5HzORPQVkAPpVwULfOLwSg0QrkMBJSwXw24zPaSfGgQc%2BFpQOjxxubrGHx9kjvwmt%2FjPfPQ8i32qP913HTxrzONw8Rbnt3JyPVe3mxUfq2RuAqgbu1aXMY%2BTV%2Fi9Y%2FW6aM%2Ftl8j8OzPlpleSlAfHcC13nGPmRs7Lcgj68K7B4HktZdfnpVafCcgA4j55f4JZD73bOmhb9LU9%2FbaVoaXd8a%2Fu224cZ5PGifPiORk0TcFwjbh9ziX8QZTt5ZB6KyY%2FaR88zcmMViPj%2Bdm%2BlHmH4ApadfReG0wdSmlcahp3nadr8B37%2FNXw%3D%3D)
