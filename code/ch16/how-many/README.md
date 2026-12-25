# How many samples are enough?

## Question

The second version does 2% more work. How often does a benchmark say so, if it takes 1, 3, 11 or
101 samples?

## Hint

Do not look for a formula. Try it 4,000 times.

## Explanation

The program measures both versions 20,000 times. Then it plays a benchmark: it draws n times
of each from this pool, compares the two medians, and notes whether the right version has won.
It does this 4,000 times for each n.

## Answer

It depends on the spread. The table shows for each n how often the result is right.
