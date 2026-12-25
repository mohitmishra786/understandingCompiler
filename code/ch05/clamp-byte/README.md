# A number that has to fit into a byte

## Question

A brighter picture: each color value is increased, and what does not fit into 0
to 255 has to stop at the end of the range. How many tests does that need?

## Hint

Which bits does a number from 0 to 255 never have? What do negative numbers and
too large ones have in common?

## Explanation

The plain way asks two questions, "below 0?" and "above 255?".

A number from 0 to 255 uses only the lowest eight bits. Each other number has a
one somewhere above them: a large one because it is large, a negative one
because its sign is there. So one test, `x & ~255`, finds both kinds.

Then only the sign has to decide. `~x >> 31` fills the number with copies of the
changed sign: ones for a number that is too large, zeros for a negative one. The
lowest eight bits of this are 255 or 0.

## Answer

One for most numbers. Only those that do not fit need a second look.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9UX9rwjAQ%2FSpHBqOVqm3FTarWP%2FYB9gGMlBpjDdSk5MeWIfrZd9W6TQceJORy715e3h2I4cYIJQ3JlgciNiRLIlKXsnJlxUlGGImIUU6zNnkSktVuw2Fm7EZIO9jlVFLp8DgpLLC63DfF%2BsvyAG%2FAh1QeqAQMza3TEoIOGQYeZhDDAlcGHnJIx2PM2h3zcErl8T%2Fxp7C7Yi2suWcXW0DCZzhhfwhdDHugnDUC1aotvmNVS7%2BA3vDS1IaHOZzw%2BRxGybRrkrwqrfjgGcQRNimoS11hVtY1KMnND8H9n%2FxFNfrF1L4RNde%2FnhJWJS8pllRjL2aT%2FnsKfbRxzpJXcoyuONZ6n46SyQPw6gpPb0alnbE301pKVeyxXvMVlY1bA%2FeWo2RK3iiBrfwzsEKbwGcgRmkI%2FRzcBDpv%2FeAMCtCMs7ulweKDj%2BokieP4TnwreXX8BncHveA%3D)
