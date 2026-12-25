# How large is too large?

## Question

`point_key` calls `stir` three times, and `line_key` calls `point_key` twice.
Which of these calls do GCC, Clang and Go replace by the body?

## Hint

Each compiler has a number for the size of a function and a limit. All three
print them if you ask.

## Explanation

`stir` is small enough for all of them. `point_key` holds three copies of it. For
Go this is above the fixed limit of 80, so both calls stay. GCC compares the
growth of the caller with a limit that is lower at `-O2` than at `-O3`. Clang has
the most generous limit of the three.

The numbers of different compilers have different units. Only the comparison
with the limit of the same compiler means something.

## Answer

All of them replace `stir`. For `point_key` the answer depends on the compiler and
on the level, and the captured messages show it.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNVFtvokAU%2Fisnsy%2BgtOVSsVg1WTc%2B9WH3XWgDiEjEGRaGRKX%2B9z3DcNGua5ZEOHPOd%2B7fWJEiKoqE0YJMVhVJ1mRiaCT1aVz6cUQmJCQaKViZh%2BLwLaFhWq4jmBZ8nVD%2BuJ271KUF93kSQokay%2FzgUPAkV7rTVustB9WllUsBny28z%2BAAA9APztIaj52FUb62phkoW5hOwbDgE4%2FzORiOitgRDBG%2FtEfP9sJ%2B7vEYSqLsTjWYIfJltFz8%2BG4vWmQe8TKnwqHBW2g43%2BohYyh97KJj38jhopHjhXzqm2ri1wPoX4aGjWtwxN9JbRN27mlCozpRiFvgfdhNzvYry9Pgi54z1P6Vsq%2B39tPRrxaMVjA9Fd6lS%2FP0LhhSOODHkB8BFuORxSIFQrbPkjTKe5qQMDZsE00s45I%2F5OGnCQ%2FIjFlojMlZu4OzbuFCQTvTMl7uBPVauHnF0phd0jTzwx3qYe8nVIw62Wcs5%2BCSzZ67RGg2JQ3llpCdh2a2avMFnKzLb%2FBTqgU3p1PD%2BtzO58jKwTUnO9eGj%2FJ8RUahuiQihrEaUtR11Xt5w7Ug4ZBnp5vl%2FQfTmphPTzGbUIwpiNakEOJbwxWxcEBK3cnSVXSfWy53eQe9xSns9LJRsR9FlZmKKKIwmaEuW8kKvICxtBJovmE5%2BMIqLYquvuIZ%2Fx50HYXhUIaQuOALLmhxQY%2BT6VbtFLrmK18DXYPgrPUDqQINUD0%2Bqx6unudlJGPUhdWvZANpRBURUsVkjuPobaLMp0mouIQzhp3RI0S%2FSz8FvHOFS9QuAvLy8VeO6VKKYLarbf%2B8eHFqmLZ%2BdUnExfDOfwBXcdgT)
