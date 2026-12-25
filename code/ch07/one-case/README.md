# One case out of three

## Question

`fare` knows three kinds of vehicles. `taxi` calls it with the constant `TAXI`.
What is left of the two questions in `fare`?

## Hint

Write the body of `fare` into `taxi` and replace `v` by `TAXI`.

## Explanation

After the copy, `v == BUS` compares two constants, and the answer is known before
the program runs. So is `v == TRAIN`. The two answers and everything behind them
disappear, and `4 + 2 * km` is one `lea`.

The five languages differ in what the caller writes: a constant, a type or a name
from an enumeration. They end at the same instruction. In C++ the type decides,
and `v.fare(km) + v.fare(km)` shows that two calls become one computation.

## Answer

Nothing. The function is one `lea` and a `ret`.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNVm1vnDgQ%2Fis%2BTpWgsJuFTV9Eu1HbkyLlS%2B%2FU5qKTShQ5rHdjBQzCZtN0y3%2FvjG1Ys91sji%2FYnhfPzPPMwNaTTEpeCeml37YeX3ppHHkFFeuWrpmXerkXebJqmxw3TLQl2bA7nheMbMmnf79G5PLLx4vP8Pr43wXp3mUiE1JRxXPChSIr2jB%2FZLWJtOC%2BDDKxzQSBh6%2BIvyGLBfoLzBE%2BDVNtI8j83Z6WvvB3vYSE4JWckHhmLazgFAQJeQlCOO8wQAxA0e%2Fc34%2FEWuioMaEIpa4VFY%2Fa6EAWru3GMYT65VVZ84I1uxp7%2BTp%2BnYCoqpUpvjf5OyETqZaLPH7jdVGvlyMWyTx%2Be0T5uldPxtCFoQueVE2bK%2FKplQDdAA4sApKDVwWnQ8lJp7G0JpcN5WLPCBPct3Mh2PMA1f4fDhyorH0mFCvrgipG3kMppCRXhkhnBpDbSt3dPNBH6V89TTDrfTPVd%2BO9obPp8WXfFQOtzPsr80hPkZu8rodohzh3t2Ji287ATbpDTrB2z3pBpaNublv5nBMA1nVxmHdHaBeGyczh0nzEpaaVyiVT3d4S3dd92W2pIYjIrHRO%2FRqqFNkyo%2BWq75O0t8e4U8LnSUAmZ%2FjuHZZU5Xdk02%2FxsSZpilRenJF5dEBmOAtSh5QH9ZCZoHYKd04fGlrXXKxv6HIJ1Njty7bwkyCwDjqbyp%2FfRHVTQpEKdm0SG%2BEGWWoKNdJ%2FIjldhFEokSHuk%2Fg1cTybzfYQdFA7HaG2rkaY0fwezqGkXOiBVtZVoyDYVakyT%2FfaY82GSQ1UwzPToj4sFZBwkC4IrxTFU81wvYD4MxGg0aoVuYW4t8DM0CdWQb%2BwCJmSD3wAOFM5lQy5nuImU%2F08GkT6rrHQ4HsSz%2FAUYVHuMHl5X1qwTk7WVSoqLgoumI0QIz43Y%2BBAaO5EVyNsrDkW0g%2BM8qpqMMF0YTz4E8AJGhGO3gPzZrgKQ6OaKfiWOVcH5I8FOQ1BAbR%2F%2FjQXQhH0fSibD6c6%2F4gkr4xN7y9TNRU893V8uO2GYgC2038aiKkQfuZV95l3jF7rIk5ej%2BnlkOvViFw%2F%2BNpll%2BHJ1UAPPR22ROdhw8ac7VQ%2FOgGcDrEYWJb4m8AdBNPb3wfAVLmN%2F2HJN5cNYAWliQCHYKTZtz4JX%2BBn5wVE0Hf47qOge6RvZcjZPxKmTmk6cMU42bmAvwftAZJu3x7NVzv6gCU8b6ryQijI%2FNl%2Fih%2Bz%2BE28NxrIF1Yw6JxzCuBMVlXJ1WTV0JJNamgFGFYI73X3C0yPPPI%3D)
