# Which counter may wrap around?

## Question

The same loop with an `int` and with an `unsigned` counter. Why is one of them
harder for the compiler?

## Hint

What happens for `last` = 4294967295?

## Explanation

For the largest unsigned number `i <= last` is always true, and the loop never ends.
The compiler has to respect that, so it does not know the number of rounds. An
`int` must not overflow, so the loop has `last - first + 1` rounds.

GCC 16.2 vectorizes only the version with `int`. The usual form with `<` and
`size_t` has no such problem.

## Answer

The unsigned one, because the loop may be endless.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlkdFOwzAMRX%2FFMi9saxHtJEDdyi%2FwAes0VYlbLBVnStIxUe3fSVsoAib2gPOQ6%2FgmR8rt0JFzbMRhtumQNWZJhE0pdVvWhBkqjNCZ1qq%2BuWJRTasJ1s5rTdXN82MhhRwMa%2FCvrOiaxcP8GEG%2FV2ydH2VTOj8rpCsEQlXGwuBkyEfXKsh1PtiCXCxmo7Gv44a3MM8hXRVy%2Bk7btROvFce1kP6ETv0Z8jT7L14mvOM32nmQH6SP455zOzBALrwffluZlz03ZL8SQVUnd2kYmb0fo8L4KYW4EhN7SxQfSHljAwziEEyukns8RX%2FcXZ7zqT71dJk8%2FAZN5m1Y75p0r6Y%3D)
