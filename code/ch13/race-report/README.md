# Ask ThreadSanitizer

## Question

The writer has a relaxed store where it needs a release. On x86-64 the result is right
in every run. Who finds the mistake?

## Hint

A tool can compare what the program promises with what it does.

## Explanation

ThreadSanitizer writes down which steps are ordered by the program. The two accesses
to `price` are not, so it reports a data race, also if the result was right.

With `-DORDER=memory_order_release` there is no report. Go has the same tool behind
`go run -race`.

## Answer

`-fsanitize=thread`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNplUu9v0zAQ%2FVcOI6akyn6kaIBayif4NlFpEp%2FIFBn70h5K7GA7bKXa%2F84ldtWtdaIod36%2B9%2B789sKj92SNF4ufe0FaLMpCtNJsBrlBsRBKFMLbwakxuJ7B2iCErUOp4dFRQA8SekcKQRoNXu48b8sAxK%2BHEbe7gtl1Zd6SUe2gET738fzV9svLrA9aBtuROs%2BTnXJjtjEaG1jff%2F12zyH%2FE%2BuZQuiws25XW6fR1Q5b%2BYSaMWg0NZXxQQZSQCZEuUvgZlh6K8mAGbpf6CaZCRel1CN86mE50qe9v5Y0zKbuXRaDPq%2FMvjLAKw5jBbc3N8uYSbV8sA5rfOpbUhSyi6luAWUR9ecJ7TAMzkDP4fML0oOSRHnke9xSi5C9SSytlfqc5NVspPozkMM8jwXGdcI9DSjxj8QdD%2BmENl1iHSAsX2cUfwNmF6GA7z%2Fu7oroExejQ5dMYUKTVeKdrphFFIfm8vyk3G%2FL3OF4mkWxJZXteu7bHW0r1Kb8MOct24foZ3G5nsMl%2B2elyo%2FiuTjg1Gjv%2Bfvy0zm48dJQoH%2B4Sh4%2FHn%2Fg5z9oBxF%2B)
