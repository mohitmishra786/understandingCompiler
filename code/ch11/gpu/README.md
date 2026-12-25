# One loop on a graphics card

## Question

What does the loop `y[i] += a * x[i]` look like for a graphics card?

## Hint

Who counts, if there is one thread for each element?

## Explanation

`saxpy.c` is the loop in C. Clang can compile it for NVIDIA and AMD cards on any
machine, as one thread that does all the rounds.

`saxpy.cu` is the version in CUDA. There is no loop. The function runs once for each
element, in very many threads, and each thread computes its own index.

`sh check.sh` tests the C version and compiles the other one. `bench.cu` compares the
loop and the kernel on a real card. If you have none, `sh push.sh YOUR_USER_NAME` sends
`job.py` with the sources to a card that Kaggle lends for some hours a week. It needs an
account there and the command `kaggle`.

## Answer

The loop disappears. The card starts a thread for each round.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNplT%2B2KwjAQfJVlf6lN4FrhlGqfwQewIiFJSyDuliQ9lOK7m1IOD2%2F3x%2BzH7LAzYbQxOqaI9XlCZ7AuBXpF%2Fah6izVqFBh5DHpuftgZiFp5e1VkrsqYVedZJdgEG1NwOsFDgM5qCT4Xd9ES%2FI%2BFpgQ4SkDrlqaF1nGA1Txz0MDXIcMRKENRrN86j7O7QNGAgg3cc31o6dlS%2FljzbXDehrcr1H35XeUVD2mxi%2FK0BRmTaXS5w6f45enZfbUt9x%2FkCmRHLEcK7L30zEP8c37J%2BQL1vWV8)
