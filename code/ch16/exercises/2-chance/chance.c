/* Exercise 2: n times of version A and n times of version B. The means differ. How often
 * would chance alone give a difference that is as large?
 *
 * If A and B are the same, then it does not matter which time has which name. So put all
 * 2n times into one row, shuffle it, call the first half A and the rest B, and look at the
 * difference of the means. Do this 1,000 times. Return the share of the shuffles whose
 * difference is at least as large as the real one, in either direction. */
double chance(const double *a, const double *b, int n)
{
    (void)a, (void)b, (void)n;
    return 0;
}
