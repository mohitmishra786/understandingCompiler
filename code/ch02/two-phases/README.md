# Half of a program made faster

## Question

A program makes random samples and then counts those above a limit. With `-O3`
the second phase needs a half to a third of its time. How much faster does the
program become?

## Hint

Draw the time of the program as a bar with two parts, and shrink one of them.

## Explanation

In `make_samples` each number is computed from the previous one. This is a
chain, and no option of the compiler removes it. In `count_above` the rounds
are independent, so the compiler can use vector instructions.

Let the program take 1 unit of time, and let the second phase be the share
`s` of it. If this phase becomes `f` times as fast, the new time is
`(1 - s) + s / f`. The speedup of the whole is 1 divided by this. Even for an
infinite `f` it cannot be larger than `1 / (1 - s)`. This is Amdahl's law.

`bench.c` measures both phases and the whole program, so you can compute the
prediction from the first two lines and compare it with the third one.

## Answer

As much as Amdahl's law says: the phase that stays slow sets the limit.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNUsluwjAQ%2FZWRe8kGZClUDZB%2BQnsnCAVnSKwmNoodqgrx750sVeihVW0ptvUW%2B03myjRqLZTULN5dmchZHHisymTRZgWymHHmMa3ahneHByF51eYIG21yIc28TFKZyoUDb2WmEYIYMOMlyLY%2BYgNCQ50R%2B9SoGkyJoCTCEU%2BqwTk4i1RelMiJ8o4HndXnCrVFpuCMBw8qJQvgqpXGg5agKDwY0Ii5ncprKoEGmYHV8wRswV%2FTshkktHVdG0ZeNzolkfrFgWC1elyGS3Ah8IPo2X8Mw2h9Rx4esRN7knTvsq1emCQQ%2BvZIvKXy9qMCYQyl%2BqBM8vPbAbIGITuqC32hErUwL334KdyhRy1Of8HA7xXokF4%2Fpe%2FhwbsL%2F7%2BSTBkHpbu9D5sMd4xeDZq2kQNx3YelfuCqPosKm6lnGC%2BCVUiQOpuhmdjsNYQZtcmWB0%2Fs5v3Bi%2B54e5pfttTOTA%3D%3D)
