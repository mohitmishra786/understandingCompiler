# Two versions side by side

## Question

First 301 times of A, then 301 times of B. What if another program starts in the middle?

## Hint

Measure something whose result is known: A against A.

## Explanation

If B is measured after A, everything that changes in the machine counts for or against B. In
pairs, both see the same machine. The order inside of a pair changes each time, because the
second one finds other things in the caches than the first one.

`interval` answers how sure the median is. It draws n of the n ratios again and again, some of
them twice and some not at all, and looks where 95% of the medians lie.

## Answer

In pairs the ratio stays close to 1. If the interval does not contain 1, the difference is
probably real.
