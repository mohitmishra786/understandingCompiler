# A picture of all stacks

## Question

`stir` takes most of the time, and several functions need it. Whose time is it?

## Hint

Write down not only where the program is, but also how it came there.

## Explanation

With frame pointers `perf record --call-graph fp` stores the whole list of callers. `fold.awk`
writes each list as one line and counts equal lines. `draw.awk` draws a row for each level of
calls, and the width of a function is its share of the samples.

## Answer

Read it from the bottom: `main`, then the meals, then what each meal calls. The widest one at the
top is where the time goes.
