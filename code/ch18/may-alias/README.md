# Can these two be the same place?

## Question

When may a compiler use a loaded value again after a store?

## Hint

It needs a reason why the store cannot reach the address.

## Explanation

Two `int` pointers may be equal, so the price is loaded again. A `double` cannot be stored into
an `int`, and two fields of one struct lie side by side. In these two cases one load is enough.

## Answer

If the type or the distance proves that the two places are different.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNUstqwzAQ%2FJVFp9S1G5xCWxzSXyiU3upSFFmxBcrKaGVyMP73rmyXPAgh1sWjGWZnxPaCNJFxSKL47oWpRJGnwkqsO1lrUQglUkGu8yqCZQKfWlYQGg2tN0qngC5okEDSMvBnJMhaGnyCZFmiwQBbY%2B1C8agAESazw%2FhPzlYPJfYlAn%2Fxamc8CzezbD0Ro44v8xl7HTqPs%2FbxqB1KLJHTfnEWknuesu3CmGzMa4gjV67bWn0e73evJV7JOGkhifQ9MaPu3pgUfKcCUONa6EfPeWjsuoZhfdEFDiY0EA6O%2FbStCNwOHDI3%2Blz0ia6L0wkJXc9P2ftpA4a3n%2FpEzy14SZTbt8Zqf1wkoer8ZcWUa8O0YSL7WEFGodqo%2FFUM6b9OxYVbPedvN8Q%2FfP4AMdjfpQ%3D%3D)
