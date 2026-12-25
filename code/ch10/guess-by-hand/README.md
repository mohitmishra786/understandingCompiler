# Three ways to guess

## Question

A loop with 12 rounds jumps back 11 times and then once not. How often does a
guess fail that only knows the last jump?

## Hint

It fails when the jump changes. How often does that happen in one loop?

## Explanation

`wrong_last` guesses what happened last time. In each loop it is wrong twice: at
the end, and again at the start of the next loop.

`wrong_counter` keeps a number from 0 to 3. One surprise moves it by one step and
does not change the guess yet. So it is wrong once for each loop.

`wrong_history` has a counter for each pattern of the last four jumps. After
"yes, no, yes, no" it looks at a counter that has only seen this case, and
learns patterns that confuse the other two.

`show.c` prints the wrong guesses for six patterns. No method helps with random
jumps.

## Answer

Twice in each loop. A counter fails once, and a history can learn short loops.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq1VOFu2jAQfpWbJ60BQkuo1kmEdNoT7AEaNLmOSbIFO7IdIcR4993FTqBVJfgzI5Hk%2FPm7u%2B%2FOd2RWWltrZdnq5cjqgq2SmDVclR0vJVsxwWJmdWcEfXyulWi6QsLauuJV6%2Ba%2Bes7VwxR%2BgNF70Fv43e1aG0PODjmDrTYguahAKwmu4g723ILjf6QCrgpEqYBylQSNf8bew%2FQhV7VCrNGq%2FNVw6yKB8TkQFTcw7T1M0kuM0J1y0lyDVbV12hw%2Bht3gEzDRskO5YE%2B5VLxtpZIFEBxcvZN96MdcAa6RDTJYpN7Wk3mGDO4Od8FMAkRp8JJ6CWezCQQmWp5plgUQfMo8T3qGDLyBxm%2Bc%2FMNI1xnlWXDnROliMou%2BCgnsJFdUDJ2zGJa98XEwHqTFGlFi1nFXiz6xRnKjInoL0sdA3dCHLovJWYQtRKNtCDQEE07CGn19H79mGM4KHtM3cQ%2BbzxjxGTrvoYshn1va4ePqxCNlBsvba3KR8Sg7ZJeFfVO5aMwCvUyogv7sBfYchhd4FDdoeL2otzT7FRHsS%2FK0QctxcUqp4%2BnujhfZSCHxVEsdTz1BNJ2ydUn3oLdSt9MxutH9xdji8BjGAnG91s5zDef%2Fn9T2hULaXFd8AL4TPpjf608r5Br1z%2FUaW%2FHvgIIvkHy9ViqcqkLv2rpBL%2BPkZaJMnpa4pVvnRzKb%2F1zCHIdtJpJv7LTB3z9L4tHR)
