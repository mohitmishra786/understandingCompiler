# Work that is the same in each round

## Question

The expression `x * x + 2 * x + 1` stands inside the loop. How often is it
computed?

## Hint

Nothing inside the loop changes `x`.

## Explanation

The C compilers compute it once, in front of the loop, and keep the result in a
register. `share` has a division that never changes either, and it stays where
it is: if the array has only zeros, the source divides nothing, and a division
in front of the loop could stop the program with an error.

Compare with the version in Go.

## Answer

In C once. The compiler moves it out, because nobody can see the difference.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVUsFy2yAQ%2FZUtvUi2ZBt5Jk0dKbee27vxZKiMZCYSUECOU8f%2F3gXZrjPTTqccWN4uvN3l7ZE44ZzUypHV%2BkjklqxoRjqu2oG3gqxITTLi9GDrAD5KVXfDVkDp%2FFYqP9s9MsXUXsstNHwrkgGdy%2BLJw8Rk0GnVgsrg6jykTB2ZAlyNtpDECxIqWDygKUGhmU7T8UZYZi03GI5mAskBtwNMoThbmj4wdQoVzCfwZS%2Fs63e9fYWXnYYdd%2BB0L%2FxOYo5WeAdcgfgx8A4Mtx50Axxa2fgZTObnFtyO23%2F1EJ7cwMDl%2Frct2UASe3qExY372vG0imlgPtKPTaIOte6N7IT9rRWpW3pXYEgbP4pI8q8F5I3SubdC5HtRe23lTwE5SlbV9BM5ZZe3ddC5WNL7PxPcvA1wUFZ3Xd5pbdwN2%2BbCV7ybm1bfDo7h9TP6oedSBb1kbzSKwEjTe0aigvNWr5SWqpNKMNUMqh5HysB6M353hqKPpxTwv5kPvy1hVYHFvALM6GV%2BnJcKDpM4LXGnIXQ6j0tkD7UkZyYTWC55jjQDTEahLGFJTzFTrATdaUCon1kvNvChgs%2Fw9oaARkDvR1SMqCyX9FoSV7JOGHmxOByMpOdqkLn3s28W83YKw%2Fo5xv4qd9vR4m7xTq6gwOb0CxxbMIo%3D)
